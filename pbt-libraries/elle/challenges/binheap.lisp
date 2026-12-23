(elle/epoch 22)
;; A binary heap, and a function that turns one into a sorted list but forgets to sort all of it.
;; challenges/binheap.md
;;
;; A heap is nil, or an array of its head, its left heap and its right heap.

(fn [check challenge values]
  (defn heap-from [least size]
    "A generator of a heap whose head is LEAST or more. Each child has half of
     SIZE, and size 0 makes nil."
    (if (= size 0)
      (check:constant nil)
      (check:one-of [(check:constant nil)
                     (check:bind (check:int least 2147483647)
                                 (fn [head]
                                   (let [child (heap-from head (/ size 2))]
                                     (check:map
                                       (fn [[left right]] [head left right])
                                       (check:tuple child child)
                                       :from (fn [[_ left right]] [left right]))))
                                 :from (fn [heap]
                                         (when (array? heap) (get heap 0))))]
                    :weights [1 3])))

  ; Every heap of a smaller size is one of size 20 too, so a heap reflects
  ; through that size.
  (def heaps
    (check:bind (check:int 0 20) (fn [size] (heap-from 0 size))
                :from (fn [_] 20)))

  (defn elements [heap]
    "The elements of HEAP, in no useful order."
    (if (nil? heap)
      []
      (let [[head left right] heap]
        (concat [head] (elements right) (elements left)))))

  (defn merged [a b]
    "The heap of the elements of the heaps A and B."
    (cond
      (nil? a) b
      (nil? b) a
      true
        (let [[x a-left a-right] a
              [y b-left b-right] b]
          (if (<= x y)
            [x (merged a-right b) a-left]
            [y (merged b-right a) b-left]))))

  (defn wrongly-sorted [heap]
    "The head of HEAP and the elements of its merged children. The defect is
     that the children should be sorted by the same function."
    (if (nil? heap)
      []
      (let [[head left right] heap]
        (concat [head] (elements (merged left right))))))

  (defn sorts? [heap]
    "Whether `wrongly-sorted` sorts the elements of HEAP."
    (let [answer (wrongly-sorted heap)]
      (and (= answer (sort answer)) (= answer (sort (elements heap))))))

  [(challenge "binheap" "Binary Heap" :spec "binheap" :generator heaps
              :property sorts? :smallest [0 nil [0 [0 nil nil] [1 nil nil]]])])
