from src.tokenizer import CharTokenizer

sample_text = "hello world"
tokenizer = CharTokenizer(sample_text)

encoded = tokenizer.encode("hello")
decoded = tokenizer.decode(encoded)

print("Vocab size:", tokenizer.vocab_size)
print("Encoded:", encoded)
print("Decoded:", decoded)
