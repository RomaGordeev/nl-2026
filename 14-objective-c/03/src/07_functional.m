// Функциональный стиль: блоки как значения, map/filter/reduce, композиция, NSPredicate.
#import <Foundation/Foundation.h>

// [fp]
// Префикс oc_ у методов категории на NSArray — защита от конфликта с системными/сторонними методами.
@interface NSArray<ObjectType> (FP)
- (NSArray *)oc_map:(id (^)(ObjectType x))f;
- (NSArray<ObjectType> *)oc_filter:(BOOL (^)(ObjectType x))pred;
- (id)oc_reduce:(id)initial with:(id (^)(id acc, ObjectType x))f;
@end

@implementation NSArray (FP)
- (NSArray *)oc_map:(id (^)(id))f {
    NSMutableArray *out = [NSMutableArray arrayWithCapacity:self.count];
    for (id x in self) [out addObject:f(x)];
    return [out copy];                          // наружу — неизменяемый результат
}
- (NSArray *)oc_filter:(BOOL (^)(id))pred {
    return [self objectsAtIndexes:[self indexesOfObjectsPassingTest:
            ^BOOL(id x, NSUInteger i, BOOL *stop) { return pred(x); }]];
}
- (id)oc_reduce:(id)acc with:(id (^)(id, id))f {
    for (id x in self) acc = f(acc, x);
    return acc;
}
@end
// [/fp]

// [compose]
typedef id (^Fn)(id);
Fn compose(Fn f, Fn g) { return ^id(id x) { return g(f(x)); }; }   // g ∘ f

Fn adder(NSInteger n) {                          // каррирование: функция возвращает функцию
    return ^id(NSNumber *x) { return @(x.integerValue + n); };
}
// [/compose]

int main(void) {
    @autoreleasepool {
        // [use]
        NSArray<NSNumber *> *nums = @[@1, @2, @3, @4, @5, @6];

        NSArray *squares = [nums oc_map:^id(NSNumber *x) { return @(x.intValue * x.intValue); }];
        NSArray *evens   = [nums oc_filter:^BOOL(NSNumber *x) { return x.intValue % 2 == 0; }];
        NSNumber *sum    = [nums oc_reduce:@0 with:^id(NSNumber *acc, NSNumber *x) {
            return @(acc.intValue + x.intValue);
        }];
        NSLog(@"squares=%@ evens=%@ sum=%@", [squares componentsJoinedByString:@","],
              [evens componentsJoinedByString:@","], sum);

        Fn inc = adder(1), dbl = ^id(NSNumber *x) { return @(x.intValue * 2); };
        Fn incThenDouble = compose(inc, dbl);
        NSLog(@"(5+1)*2 = %@", incThenDouble(@5));

        NSArray *pipeline = [[[nums oc_filter:^BOOL(NSNumber *x) { return x.intValue > 2; }]
                              oc_map:incThenDouble]
                             oc_map:^id(NSNumber *x) { return x.stringValue; }];
        NSLog(@"pipeline: %@", [pipeline componentsJoinedByString:@" "]);
        // [/use]

        // [builtin]
        NSArray *people = @[@{@"name": @"Ann", @"age": @31}, @{@"name": @"Bob", @"age": @17},
                            @{@"name": @"Eve", @"age": @45}];
        NSPredicate *adults = [NSPredicate predicateWithFormat:@"age >= 18"];
        NSArray *names = [[people filteredArrayUsingPredicate:adults] valueForKey:@"name"];
        NSLog(@"adults: %@", [names componentsJoinedByString:@", "]);
        NSLog(@"max age=%@ avg=%@", [people valueForKeyPath:@"@max.age"],
              [people valueForKeyPath:@"@avg.age"]);
        // [/builtin]
    }
    return 0;
}
