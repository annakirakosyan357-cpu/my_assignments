// Linear / Quadratic Solver in JavaScript

const readline = require('readline');

const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout
});

rl.question("Enter coefficient a: ", function(a) {
    rl.question("Enter coefficient b: ", function(b) {
        rl.question("Enter coefficient c: ", function(c) {
            a = parseFloat(a);
            b = parseFloat(b);
            c = parseFloat(c);

            if (a === 0) {
                if (b === 0) {
                    console.log(c !== 0 ? "No solution" : "Infinite solutions");
                } else {
                    let x = -c / b;
                    console.log("Linear solution: x =", x);
                }
            } else {
                let D = b*b - 4*a*c;
                if (D > 0) {
                    let x1 = (-b + Math.sqrt(D)) / (2*a);
                    let x2 = (-b - Math.sqrt(D)) / (2*a);
                    console.log("Two real solutions: x1 =", x1, ", x2 =", x2);
                } else if (D === 0) {
                    let x = -b / (2*a);
                    console.log("One real solution: x =", x);
                } else {
                    let real = -b / (2*a);
                    let imag = Math.sqrt(-D) / (2*a);
                    console.log(`Two complex solutions: x1 = ${real}+${imag}i , x2 = ${real}-${imag}i`);
                }
            }
            rl.close();
        });
    });
});
