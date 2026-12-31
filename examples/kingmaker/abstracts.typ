#let chinese-abstract = (
  keywords: ("策略性投票", "社會選擇理論", "投票規則", "選舉模擬"),
  body: [
    #set text(lang: "zh", region: "tw")

    吉巴德－薩特思韋特定理（Gibbard–Satterthwaite theorem）指出：對於至少有三個可能勝出的選項、依選民偏好排序決定單一勝者的確定性投票規則，若該規則並非獨裁，就無法排除策略性操弄。本論文探討此一定理在實務上的意涵：在不同選舉條件和選民行為模型下，各種投票規則受到策略性投票影響的程度有何差異？

    為此，本研究開發模組化的選舉模擬框架 `kingmaker`，以刻畫不同群體的偏好分布與投票行為，並系統性比較不同投票規則下，策略性投票影響選舉結果的頻率、幅度與型態。模擬結果顯示，策略的成效取決於選民群體的組成、各群體採用的策略，以及投票規則本身；在一種情境下有效的策略，換到另一種情境未必有效。這些比較有助於釐清：理論上可被操弄的投票規則，在何種條件下會受到足以改變選舉結果的影響。
  ],
)

#let english-abstract = (
  keywords: ("strategic voting", "social choice theory", "voting rules", "election simulation"),
  body: [
    The Gibbard–Satterthwaite theorem @gibbard-satterthwaite-theorem establishes that any non-dictatorial voting rule with at least three alternatives is inherently vulnerable to strategic manipulation. This thesis examines the practical consequences of the Gibbard-Satterthwaite theorem by analyzing the susceptibility of various voting methods under a range of social conditions and models of voter behavior. To support this analysis, a modular and performant simulation framework---`kingmaker`---is developed for granular modeling of electoral conditions across diverse strategic environments and preference distributions. Using `kingmaker`, this thesis offers a systematic evaluation of the frequency, impact, and structure of strategic voting across multiple electoral systems. The results yield empirical insight into the robustness of these systems and identify the conditions under which theoretical manipulability becomes operationally significant.
  ],
)
