(define (caar x) (car (car x)))
(define (cadr x) (car (cdr x)))
(define (cadar x) (car (cdr (car x))))
(define (cdar x) (cdr (car x)))
(define (cddr x) (cdr (cdr x)))

;; Problem 13
;; Returns a list of two-element lists
(define (enumerate s)
  ; BEGIN PROBLEM 13
  (define (list-picker picked x) (if (null? picked) '()
  (cons (list x (car picked)) (list-picker (cdr picked) (+ x 1))))) (list-picker s 0)
  ; END PROBLEM 13
  )


;; Problem 14

;; Return the value for a key in a dictionary list
(define (get dict key)
  ; BEGIN PROBLEM 14
  (cond
    ((null? dict) #f)
    ((eq? (car (car dict)) key)
     (car (cdr (car dict))))
    (else
     (get (cdr dict) key)))
  ; END PROBLEM 14
)

;; Return a dictionary list with a (key value) pair
(define (set dict key val)
  ; BEGIN PROBLEM 14
  (cond
   ((null? dict)
    (list (list key val)))
   ((eq? (car (car dict)) key)
    (cons (list key val)
      (cdr dict)))
    (else
      (cons (car dict)
        (set (cdr dict) key val))))
  ; END PROBLEM 14
)

;; Problem 15

;; implement solution-code
(define (solution-code problem solution)
  ; BEGIN PROBLEM 15
  (cond
  ((eq? problem '_____)
  solution)
  ((pair? problem)
   (cons (solution-code (car problem) solution)
   (solution-code (cdr problem) solution)))
   (else
   problem))
  ; END PROBLEM 15
  )
