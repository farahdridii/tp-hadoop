package org.esenhadoop;

import java.io.IOException;
import org.apache.hadoop.conf.Configuration;
import org.apache.hadoop.io.IntWritable;
import org.apache.hadoop.io.LongWritable;
import org.apache.hadoop.io.Text;
import org.apache.hadoop.mapreduce.Mapper;

// Émet (colonne clé, colonne valeur), par défaut (sport, total des médailles)
public class OlympixMapper extends Mapper<LongWritable, Text, Text, IntWritable> {
    @Override
    protected void map(LongWritable key, Text value, Context context)
            throws IOException, InterruptedException {
        Configuration conf = context.getConfiguration();
        int mapKey = conf.getInt("MAP_KEY", 5);
        int mapValue = conf.getInt("MAP_VALUE", 9);
        String[] colonnes = value.toString().split(",");
        int nombre = Integer.parseInt(colonnes[mapValue].trim());
        context.write(new Text(colonnes[mapKey]), new IntWritable(nombre));
    }
}
