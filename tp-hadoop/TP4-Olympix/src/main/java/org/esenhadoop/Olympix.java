package org.esenhadoop;

import java.io.IOException;
import org.apache.hadoop.conf.Configuration;
import org.apache.hadoop.fs.Path;
import org.apache.hadoop.io.IntWritable;
import org.apache.hadoop.io.Text;
import org.apache.hadoop.mapreduce.Job;
import org.apache.hadoop.mapreduce.lib.input.FileInputFormat;
import org.apache.hadoop.mapreduce.lib.output.FileOutputFormat;

public class Olympix {
    public static void main(String[] args)
            throws IOException, InterruptedException, ClassNotFoundException {
        if (args.length < 2) {
            System.err.println("Usage: Olympix <input> <output> [MAP_KEY MAP_VALUE]");
            System.exit(-1);
        }
        Configuration conf = new Configuration();
        if (args.length >= 4) {
            conf.setInt("MAP_KEY", Integer.parseInt(args[2]));
            conf.setInt("MAP_VALUE", Integer.parseInt(args[3]));
        }
        Job job = Job.getInstance(conf, "Olympix Medal Count");
        job.setJarByClass(Olympix.class);
        job.setMapperClass(OlympixMapper.class);
        job.setReducerClass(OlympixReducer.class);
        job.setOutputKeyClass(Text.class);
        job.setOutputValueClass(IntWritable.class);
        FileInputFormat.addInputPath(job, new Path(args[0]));
        FileOutputFormat.setOutputPath(job, new Path(args[1]));
        System.exit(job.waitForCompletion(true) ? 0 : 1);
    }
}
