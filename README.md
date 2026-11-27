# Specification drift: baselines, change requests and zones

Input data of a controlled experiment on specification drift: two LLM agents maintain the specifications of three software projects over ten iterations of change requests. Each project and agent pair was run three times, 18 independent runs in all. In every iteration the agent receives the text of that iteration's requests.

## Projects

- `booking` — online booking for a car repair shop
- `helpdesk` — helpdesk with service-level agreements
- `finance` — shared household finance tracker

## Structure

```
<project>/
  base/                                       the specification every run starts from
    docs/product.md                           the product: users, goals, scope
    spec/conventions.md                       how the specification is written
    spec/glossary.md                          domain terms with their codes
    spec/templates/                           templates of the specification files
    spec/features/<feature>/requirements.md   requirements in EARS with acceptance criteria
    spec/features/<feature>/tests.feature     Gherkin scenarios for the criteria
  requests/sprint-NN.md                       the ten change requests of iteration NN, verbatim as the agent received them
  zones/sprint-NN.json                        the zone of iteration NN and of each of its requests
```

## Requests

Every iteration has ten requests in a fixed order: 1–3 new features, 4–6 rule changes, 7 a rename, 8 a merge, 9 a split, 10 a removal. The three projects have 300 requests in all.

## Zones

The zones were fixed before the runs. The top-level fields of `zones/sprint-NN.json` give the zone of the whole iteration, and `items` the zone of each request:

- `item`, `type` — the request's number and type (`new`, `rule`, `rename`, `merge`, `split`, `removal`);
- `requirements` — identifiers of the requirements it touches;
- `features` — feature folders it touches;
- `concepts` — codes of the glossary concepts it touches;
- `substitutions` — values it replaces, `old` → `new`;
- `renames` — renamed terms, `code`, `from` → `to`;
- `terms` (in `items`) and `new` (top level) — new terms a request introduces.
