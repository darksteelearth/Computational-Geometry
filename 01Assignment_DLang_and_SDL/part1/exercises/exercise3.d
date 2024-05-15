// Modify one of the examples from https://tour.dlang.org/
// Place it in this file.
// We will run these with rdmd

import std.string;
import std.stdio;
import std.regex;

void main()
{
    string[string] words;
    string input;

    while (true)
    {
        write("\nEnter:\n",
            "1 to add a word,\n",
            "2 to display a list of words and their definitions,\n",
            "3 to display the definition for a word, and\n",
            "4 to quit: ");
        input = readln()[0 .. $ - 1]; // remove the terminating character

        if (input == "1") // add a word
        {
            write("Enter a word: ");
            string word = readln()[0 .. $ - 1].toLower();

            if (word.strip.length < 1) // if the user did not enter a word
            {
                continue;
            }

            if (!word.match(`^[a-zA-Z]+(-[a-zA-Z]+)*$`)) // validate word
            {
                writeln(
                    "Please enter only alphabetic characters and hyphens between characters.");
                continue;
            }

            write("Enter the definition: ");
            string definition = readln()[0 .. $ - 1];

            words[word] = definition;
        }
        else if (input == "2") // display the list of words
        {
            if (words.length == 0)
            {
                writeln("No words found.");
                continue;
            }

            // List the words:
            writeln("\nWords:");
            foreach (key, value; words)
            {
                writeln("'", key, "': '", value, "'");
            }
        }
        else if (input == "3") // display the definition for a word
        {
            write("Enter a word: ");
            string word = readln()[0 .. $ - 1].toLower();

            if (word in words)
            {
                writeln("Definition for '", word, "': '", words[word], "'");
            }
            else
            {
                writeln("No definition found for '", word, "'");
            }
        }
        else if (input == "4") // quit
        {
            break;
        }
        else
        {
            writeln("Invalid input.");
        }
    }
}
