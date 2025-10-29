function word = generateReadableWord()
    % Generate random 5-letter readable English-like word
    
    vowels = ['A', 'E', 'I', 'O', 'U'];
    consonants = ['B','C','D','F','G','H','J','K','L','M','N',...
                  'P','Q','R','S','T','V','W','X','Y','Z'];

    % Randomly decide whether to start with a vowel or consonant
    startWithVowel = rand > 0.5;
    
    word = '';
    for i = 1:5
        if mod(i + startWithVowel, 2) == 0
            % Choose consonant
            word = [word consonants(randi(length(consonants)))];
        else
            % Choose vowel
            word = [word vowels(randi(length(vowels)))];
        end
    end
    
    % Capitalize first letter
    word(1) = upper(word(1));
end
