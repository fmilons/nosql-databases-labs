#Your Jruby script code goes here
import 'org.apache.hadoop.hbase.client.HTable'
import 'org.apache.hadoop.hbase.client.Put'
import 'javax.xml.stream.XMLStreamConstants'

def jbytes(*args)
  args.map { |arg| arg.to_s.to_java_bytes }
end

factory = javax.xml.stream.XMLInputFactory.newInstance
reader = factory.createXMLStreamReader(java.lang.System.in)
document = nil
buffer = nil
current_tag = nil

table = HTable.new(@hbase.configuration, 'foods')
table.setAutoFlush(false)
while reader.has_next
  type = reader.next

  if type == XMLStreamConstants::START_ELEMENT
    tag = reader.local_name

    if tag == 'Food_Display_Row'
      document = {}
    elsif document
      current_tag = tag
      buffer = []
    end
      elsif type == XMLStreamConstants::CHARACTERS
    buffer << reader.text unless buffer.nil?
      elsif type == XMLStreamConstants::END_ELEMENT
    tag = reader.local_name

    if tag != 'Food_Display_Row' && document && current_tag == tag
      document[tag] = buffer.join
      buffer = nil
      current_tag = nil
    end
        if tag == 'Food_Display_Row' && document
      p = Put.new(*jbytes(document['Food_Code']))

      document.each do |name, value|
        unless name == 'Food_Code'
          p.add(*jbytes('fact', name, value))
        end
      end

      table.put(p)
      document = nil
    end
    end
end

table.flushCommits()
#Do not remove the exit call below
exit
