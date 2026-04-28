notes = [:cs5, :b4, :b4, :b4,:a4, :b4, :b4, :b4, :b4]
i=0
use_synth :blade
use_bpm 112


define :parameterize do  |parameterize, s|
  play :a4
  sleep 0.5
  play :b5
  sleep 0.5
  play :a5
  sleep 0.5
  play :b5
  sleep 0.5
  play :cs6
  sleep 0.5
  play :a5
  sleep parameterize
  play :fs5
  sleep 0.25
  play :fs5
  sleep 0.25
  play :d6
  sleep 0.5
  play :d6
  sleep 0.5
  play :d6
  sleep 0.5
  play :cs6, sustain: s
  sleep 2
  play :b5
  sleep 0.5
  play :a5
  sleep 0.5
  play :b5
  sleep 0.5
  play :cs6
  sleep 0.5
  play :a5
  sleep 1
end

#-------------------------music starts here-------------------------#
instrumental1="C:/Users/mia_kuwabara/Downloads/Tate McRae - greedy_Instrumental).mp3"

live_loop :background do
  sample instrumental1, amp: 0.5
  sleep sample_duration(instrumental1)
  stop
end

live_loop :tatemcrae_song do
  9.times do
    play (notes[i])
    sleep 0.5
    i=i+1
  end
end


parameterize 1.5, 8

live_loop :tatemcrae_song1 do
  play :fs5
  sleep 0.5
  play :fs5
  sleep 0.5
  play :b5
  sleep 0.5
  play :b5
  sleep 0.5
  play :b5
  sleep 0.5
  play :b5
  sleep 2
  
  parameterize 0.5, 1
  
  play :e6
  sleep 0.5
  play :cs6
  sleep 1
  play :a5
  sleep 0.5
  play :gs5
  sleep 1
  stop
end

sleep 2

live_loop :tatemcrae_song2 do
  with_synth :hollow do
    play :fs5
    sleep 0.5
    play :fs5
    sleep 0.5
    play :b5
    sleep 0.5
    play :b5
    sleep 0.5
    play :b5
    sleep 0.5
    play :b5
    sleep 2
    
    parameterize 0.5, 1
    
    play :e6
    sleep 0.5
    play :cs6
    sleep 1
    play :a5
    sleep 0.5
    play :gs5
    sleep 1
  end
  stop
end

sleep 4

live_loop :tatemcrae_song3 do
  with_synth :dark_ambience do
    play :fs5
    sleep 0.5
    play :fs5
    sleep 0.5
    play :b5
    sleep 0.5
    play :b5
    sleep 0.5
    play :b5
    sleep 0.5
    play :b5
    sleep 2
    
    parameterize 0.5, 1
    
    play :e6
    sleep 0.5
    play :cs6
    sleep 1
    play :a5
    sleep 0.5
    play :gs5
    sleep 1
  end
  stop
end

a= 1.25
4.times do
  sample :ambi_glass_hum, amp: a
  sleep 0.5
  a=a-0.25
end


