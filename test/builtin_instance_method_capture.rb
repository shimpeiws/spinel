# Klass.instance_method(:sym) on a builtin class whose instance method no
# program def compiles (IO#close, a name no BAI row covers) used to warn and
# raise NotImplementedError: the builtin has no scope to capture, so the
# lookup found nothing to bind. A top-level __bam_ forwarder stands for it,
# the same shape a builtin receiver's method(:sym) takes, unbound.
u = IO.instance_method(:close)
p u.class
p u.name
p u.owner
p u.arity
p u == IO.instance_method(:close)
p IO.instance_method(:is_a?).owner
p File.instance_method(:close).owner
p String.instance_method(:upcase).owner
p String.instance_method(:upcase).arity
begin
  IO.instance_method(:nosuch)
rescue NameError => e
  puts "#{e.class}: #{e.message.include?("nosuch")}"
end
begin
  u.call
rescue NoMethodError => e
  puts "#{e.class}: #{e.message.include?("call")}"
end
class S2 < String; end
p String.instance_method(:upcase).bind(S2.new("ab")).call
