package maki;

import java.io.IOException;

/**
 * Hello world!
 */
public class App {
    public static void main(String[] args) throws IOException {
        String path = "program.txt";
        var numbers = Solution.readProgramFile(path);
        IO.println(Solution.countSteps(numbers));
        IO.println(Solution.computeLongestDistance(Solution.makeFrequencies(numbers)));
    }
}
