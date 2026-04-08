#!/bin/bash
echo "Enter a number:"
read num

fact=1
temp=$num

while [ $num -gt 1 ]
do
  fact=$((fact * num))
  num=$((num - 1))
done

echo "Factorial of $temp is: $fact"
