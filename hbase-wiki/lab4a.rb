#Your code goes here
import 'org.apache.hadoop.hbase.client.HTable'
import 'org.apache.hadoop.hbase.client.Put'

def jbytes(*args)
  args.map { |arg| arg.to_s.to_java_bytes }
end

def put_many(table_name, row, column_values)
    table = HTable.new(@hbase.configuration, table_name)
  p = Put.new(*jbytes(row))
   column_values.each do |column, value|
     family, qualifier = column.split(':')
       p.add(*jbytes(family, qualifier, value))
       end
  table.put(p)
  end

put_many 'wiki', 'My First HBase Article', {
  "text:" => "This is my first article stored using HBase.",
  "revision:author" => "Freddie Milons III",
  "revision:comment" => "My first HBase article"
}
get 'wiki', 'My First HBase Article'









#Do not remove the exit call below
exit
