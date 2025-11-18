# FPGA_Rhythm_game

A Vertical Scrolling Rhythm Game using AMD Spartan 7 FPGA board. Collaboration between Ming Qian Tang and Daniel Zhou. Project concluded in November 2024.

# Introduction
For the final project in ECE385 Fall 2024, Daniel Zhou and I have decided to work together to design and create a vertical scrolling rhythm game (VSRG) similar to osu!mania. The game has a basic title and song selection screen, a main game screen, as well as a win/loss result screen. We chose to integrate and chart a total of three songs into the game.

While in the game screen, the program plays audio loaded into DDR3 via an DS card that was pre-loaded with raw audio files stored in .wav format. Each of the four vertical scrolling lanes are bound to a eky on the keyboard. The player must hti the keys corresponding to the falling notes in order to gain points which shows on the score counter on the top right of the screen. After the song ends, the ending screen will show the result of the play and if the player passes or fails.

For more information please refer to [ARhythmia.pdf](https://github.com/BananaCondong/FPGA_Rhythm_Game/blob/main/ARhythmia.pdf) in the repository.
