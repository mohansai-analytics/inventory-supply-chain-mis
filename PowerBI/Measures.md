# Measures

## Latest Inventories

```dax
Latest Inventories = VAR LastKey = MAX('Public'[Period]) RETURN CALCULATE(MAX('Public'[Inventories]), 'Public'[Period]=LastKey)
```

## Latest Sales

```dax
Latest Sales = VAR LastKey = MAX('Public'[Period]) RETURN CALCULATE(MAX('Public'[Sales]), 'Public'[Period]=LastKey)
```

## Latest Published ratio

```dax
Latest Published ratio = VAR LastKey = MAX('Public'[Period]) RETURN CALCULATE(MAX('Public'[Published ratio]), 'Public'[Period]=LastKey)
```

## Months of sales

```dax
Months of sales = DIVIDE([Latest Inventories],[Latest Sales])
```

## Periods

```dax
Periods = DISTINCTCOUNT('Public'[Period])
```

## Case Opening

```dax
Case Opening = VAR Cutoff = MIN('Company'[Month]) RETURN CALCULATE(SUM('Company'[Opening]),'Company'[Month]=Cutoff)
```

## Case Received

```dax
Case Received = SUM('Company'[Received])
```

## Case Shipped

```dax
Case Shipped = SUM('Company'[Shipped])
```

## Case Closing

```dax
Case Closing = VAR Cutoff = MAX('Company'[Month]) RETURN CALCULATE(SUM('Company'[Closing]),'Company'[Month]=Cutoff)
```

## Case Short units

```dax
Case Short units = SUM('Company'[Short units])
```

## Fill rate

```dax
Fill rate = DIVIDE([Case Shipped],[Case Shipped]+[Case Short units])
```

