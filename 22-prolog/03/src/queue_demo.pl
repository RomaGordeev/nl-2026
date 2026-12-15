:- module(queue_demo, [queue_example/1]).

producer(Queue) :- thread_send_message(Queue, result(42)).

queue_example(Result) :-
    message_queue_create(Queue),
    setup_call_cleanup(
        true,
        ( thread_create(producer(Queue), Id, []),
          thread_get_message(Queue, result(Result)),
          thread_join(Id, true)
        ),
        message_queue_destroy(Queue)
    ).
