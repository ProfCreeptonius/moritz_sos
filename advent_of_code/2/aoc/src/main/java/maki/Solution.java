package maki;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

public class Solution {
    public static final Map<Character, Integer> charToNumMap = Map.of('r', 0, 'o', 1, 'y', 2, 'g', 3, 'b', 4, 'v', 5);

    public static List<Integer> readProgramFile(String path) throws IOException {
        byte[] bytes = Files.readAllBytes(Path.of(path));
        List<Integer> numbers = new ArrayList<Integer>();
        for (int i = 0; i < bytes.length; ++i) {
            Integer nextNum = charToNumMap.get((char) bytes[i]);
            if (nextNum != null) {
                numbers.add(nextNum);
            } else {
                IO.println("WARN: Found char: " + bytes[i]);
            }
        }
        return numbers;
    }

    public static int countSteps(List<Integer> numbers) {
        int total = 0;
        int previous = 0;
        for (int i = 0; i < numbers.size(); ++i) {
            int distance = numbers.get(i) - previous;
            if (distance <= 0)
                distance += 6;
            total += distance;
            previous = numbers.get(i);
        }
        return total;
    }

    public static Map<Integer, Integer> makeFrequencies(List<Integer> numbers) {
        Map<Integer, Integer> map = new HashMap<Integer, Integer>();
        for (Integer i : numbers) {
            if (map.containsKey(i)) {
                map.put(i, map.get(i) + 1);
            } else {
                map.put(i, 1);
            }
        }
        return map;
    }

    public static int computeLongestDistance(Map<Integer, Integer> frequencies) {
        int max_distance = 0;
        for (Map.Entry<Integer, Integer> entry : frequencies.entrySet()) {
            max_distance += 6 * (entry.getValue() - 1);
        }
        List<Integer> keys = new ArrayList<Integer>();
        for (Integer i : frequencies.keySet()) {
            keys.add(i);
        }
        keys.sort((i, j) -> {
            return j - i;
        });
        if (keys.contains(0)) {
            int index = keys.indexOf(0);
            keys.remove(index);
            keys.add(0, 0);
        }
        var steps = countSteps(keys);
        return max_distance + steps;
    }
}
