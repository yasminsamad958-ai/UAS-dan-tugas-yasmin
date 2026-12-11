package main

import (
	"fmt"
	"log"
	"net/http"
)

func main() {
	http.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "text/html; charset=utf-8")

		fmt.Fprint(w, `<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Tic Tac Toe 5x5</title>

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    min-height: 100vh;
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, #101c3c, #293e72);
    display: flex;
    justify-content: center;
    align-items: center;
    color: white;
}

.container {
    width: 95%;
    max-width: 500px;
    padding: 30px 20px;
    text-align: center;
    background: rgba(255,255,255,0.10);
    border: 1px solid rgba(255,255,255,0.2);
    border-radius: 25px;
    box-shadow: 0 15px 40px rgba(0,0,0,0.3);
}

h1 {
    font-size: 32px;
    margin-bottom: 8px;
    color: #ffffff;
}

.subtitle {
    color: #cbd5f5;
    margin-bottom: 22px;
}

.status {
    background: #ffffff;
    color: #263c70;
    padding: 13px;
    border-radius: 12px;
    font-weight: bold;
    margin-bottom: 20px;
}

.board {
    display: grid;
    grid-template-columns: repeat(5, 1fr);
    gap: 7px;
    max-width: 350px;
    margin: auto;
}

.cell {
    aspect-ratio: 1;
    border: none;
    border-radius: 10px;
    background: #f0f4ff;
    color: #253d79;
    font-size: clamp(23px, 7vw, 38px);
    font-weight: bold;
    cursor: pointer;
    transition: 0.2s;
}

.cell:hover:empty {
    background: #d2e0ff;
}

.cell.x {
    color: #2878e8;
}

.cell.o {
    color: #e34f75;
}

.cell.winner {
    background: #ffe47a;
}

.reset {
    margin-top: 23px;
    padding: 13px 28px;
    border: none;
    border-radius: 12px;
    background: #f8c84e;
    color: #24365f;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
}

.reset:hover {
    background: #ffdc78;
}

.footer {
    margin-top: 20px;
    font-size: 12px;
    color: #cbd5f5;
}
</style>
</head>

<body>
<div class="container">
    <h1>TIC TAC TOE</h1>
    <p class="subtitle">Permainan 5 x 5</p>

    <div class="status" id="status">
        Giliran Pemain X
    </div>

    <div class="board" id="board"></div>

    <button class="reset" onclick="resetGame()">
        MAIN LAGI
    </button>

    <div class="footer">
        Susun 5 simbol berurutan untuk menang!
    </div>
</div>

<script>
let cells = Array(25).fill("");
let player = "X";
let gameOver = false;

const board = document.getElementById("board");
const statusText = document.getElementById("status");

function drawBoard() {
    board.innerHTML = "";

    cells.forEach((value, index) => {
        const cell = document.createElement("button");

        cell.className = "cell";
        if (value) {
            cell.classList.add(value.toLowerCase());
        }

        cell.textContent = value;
        cell.setAttribute("aria-label", "Kotak " + (index + 1));
        cell.onclick = () => play(index);

        board.appendChild(cell);
    });
}

function checkWinner() {
    const directions = [
        [0, 1],
        [1, 0],
        [1, 1],
        [1, -1]
    ];

    for (let row = 0; row < 5; row++) {
        for (let col = 0; col < 5; col++) {
            const index = row * 5 + col;

            if (cells[index] !== player) continue;

            for (const [dr, dc] of directions) {
                let count = 0;

                for (let step = 0; step < 5; step++) {
                    const r = row + dr * step;
                    const c = col + dc * step;

                    if (r < 0 || r >= 5 || c < 0 || c >= 5) {
                        break;
                    }

                    if (cells[r * 5 + c] === player) {
                        count++;
                    } else {
                        break;
                    }
                }

                if (count === 5) {
                    return true;
                }
            }
        }
    }

    return false;
}

function play(index) {
    if (cells[index] !== "" || gameOver) return;

    cells[index] = player;

    if (checkWinner()) {
        gameOver = true;
        statusText.textContent = "Pemain " + player + " MENANG!";
        drawBoard();

        document.querySelectorAll(".cell").forEach((cell, i) => {
            if (cells[i] === player) {
                cell.classList.add("winner");
            }
        });

        return;
    }

    if (cells.every(cell => cell !== "")) {
        gameOver = true;
        statusText.textContent = "PERMAINAN SERI!";
        drawBoard();
        return;
    }

    player = player === "X" ? "O" : "X";
    statusText.textContent = "Giliran Pemain " + player;

    drawBoard();
}

function resetGame() {
    cells = Array(25).fill("");
    player = "X";
    gameOver = false;

    statusText.textContent = "Giliran Pemain X";
    drawBoard();
}

drawBoard();
</script>
</body>
</html>`)
	})

	fmt.Println("================================")
	fmt.Println("TIC TAC TOE BERHASIL DIJALANKAN")
	fmt.Println("Buka: http://localhost:8080")
	fmt.Println("================================")

	log.Fatal(http.ListenAndServe(":8080", nil))
}