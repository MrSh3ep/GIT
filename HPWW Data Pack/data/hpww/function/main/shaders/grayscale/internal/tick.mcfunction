execute as @a[scores={hpww.gray.fade=1}] run function hpww:main/shaders/grayscale/internal/finish
scoreboard players remove @a[scores={hpww.gray.fade=2..}] hpww.gray.fade 1
