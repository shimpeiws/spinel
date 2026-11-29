# Binding a class value to a boxed-self method stored the box's payload word
# as the Method's self, but a class kept by id carries its id in v.i, not a
# pointer -- the collector's scan and the call's unboxing each read that id
# as a name pointer and crashed. The bind keeps the SP_BM_SELF_CLASS form:
# a name only where the class is named (SP_CLASS_BY_NAME), its id in
# self_cls otherwise.
class Object
  def itself2 = self
end

# a builtin class is an id-boxed class value
v = [String, 3][ARGV.length]
p Object.instance_method(:itself2).bind(v).call

# a user-defined class is a name-boxed class value
class Foo; end
w = [Foo, 3][ARGV.length]
p Object.instance_method(:itself2).bind(w).call

# two binds of one class are equal; of two classes are not
u = Object.instance_method(:itself2)
p u.bind(v) == u.bind([String, 3][ARGV.length])
p u.bind(v) == u.bind([Integer, 3][ARGV.length])
