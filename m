Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.68.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172856;
	b=YMyPaX2rvm+8zz0g5U97JebDRuj9rJ+5USSnQz2ocj5SsG8AOqdrE6IxrIjxRvbabakc
	 1iIpOIMFxTCrFU9OAX87IA/E8uothgpCnv9Tzgflst6OA0UZy9EiC2vQIybyviCVq5nO6
	 ywz64YIxvUBT7gE/kklTj7IAySjSRK19JKUrP+sVOsl9F/TNYy3tn6wGcz7M97rEejMBi
	 gM30pXCWH2ZSz6X4MjjIKoI/4xrU/rvNrfD17XUuvRFsuKlIXgYywhYURu/ruqIh48wOK
	 W92IvDjAf489Lc/G3tRkfS+lNC7a+suFU09nVqBcUO5XsNsTkgw5UU4TO/oCX7UA47g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172856;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=14YB9ROeb+8CQnEny+XZEoV8nODnsXyDcQe0T3Kb1E0=;
	b=I1MbQxEK3Bp1LO5+y8QfAvDxsHDQ8GlRueRuUA9iXg7wpDR+CHH3wZkp37aYlKLbPYnq
	 wxOelqUVPLMwsNKO7DXpMC8K9AoUxCRIB/LpmdfFU7OKrXOjYXdPHbZtybBzkLBpWGgAK
	 3uNWnAT0eML9wfRa0o18Pmtp4SMRBIq0sw/LRbV3ZP7w8p4Uqg1+lNm4L8MOZuw6bW2VU
	 WP4sCpumWa7TRsDjNzmAtM6LK0cZO+DVu6IJ4y20wgeLzboJEWbEaM7j4Zi8g1U3gDXvS
	 p7c5gTyCIzq4thruHeMPqYYPl8OESR7RvqAWwu+VpJNTxQ/uZMxPNpPmyzuTVERRMYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kvasnytskyi.net;
	spf=pass smtp.mailfrom=kvasnytskyi.net;
	dkim=pass header.d=kvasnytskyi.net header.i=@kvasnytskyi.net header.a=rsa-sha256 header.s=sig1 header.b=NwnQiRoe;
	arc=none smtp.remote-ip=57.103.68.15
Received: from outbound.mr.icloud.com (mr-2001b-snip4-2.eps.apple.com [57.103.68.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154FB606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 14:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 154FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kvasnytskyi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kvasnytskyi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kvasnytskyi.net header.i=@kvasnytskyi.net header.a=rsa-sha256 header.s=sig1 header.b=NwnQiRoe
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-60-percent-4 (Postfix) with ESMTPS id 8B4D01800130;
	Sun, 13 Dec 2026 14:40:52 +0000 (UTC)
X-ICL-RepId: 01a26fd9-76f8-7434-8472-26796abaace1
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kvasnytskyi.net; s=sig1; t=1797172855; x=1828708855; bh=14YB9ROeb+8CQnEny+XZEoV8nODnsXyDcQe0T3Kb1E0=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=NwnQiRoekJaeAR6erzWnjNLrBmoBB3jqgN1t2Uz0LGdgH5/A0sFJKkiKpreUnqrwdffBaG9AZ8UsOZ+4Bt4ADUletICS1h3OfYbV+yDk+Ww1QbDrd4CGPUNNVlHCjEMdBl4/74lnqFQ2fFd7VE0wQo5cLAxvQHbc86Bfa7kEfdyvgRku5zJvIHrD0aJnHLxSR/9y6R4A4Z+8tKD8TwUCY8UuRDEEo0bXCK91MqxHUlUjLfkFqqtaGdTw2tVTJW0n3mF3ke07hTNomwzK8DTURNYjZ982N6m49kJQEVjbPX8TvR6pN2nRgGAy+Z87BCUZAj7YcgG+/EXQHjaRldaG+Q==
mail-alias-created-date: 1743450725635
Received: from nebula (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-60-percent-4 (Postfix) with ESMTPSA id 63E3418001B4;
	Sun, 13 Dec 2026 14:40:49 +0000 (UTC)
From: Roman Kvasnytskyi <roman@kvasnytskyi.net>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	mfleming@cloudflare.com
Subject: [PATCH bpf-next] bpf: Free LPM trie nodes in a single traversal
Date: Sun, 13 Dec 2026 15:40:23 +0100
Message-ID: <20261213144023.2317395-1-roman@kvasnytskyi.net>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Info-Out: v=2.4 cv=GNWdgeNK c=1 sm=1 tr=0 ts=6b1eae75
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=4Xuvw5ty44FKcjjuTMQI:22 a=oWYcVIGqaGDoh1jIfkx-:22 a=VwQbUJbxAAAA:8
 a=vjukTtsuAAAA:8 a=pGLkceISAAAA:8 a=NLb4dWRdAAAA:8 a=Liqg8cVVcSG0kegEtjUA:9
 a=pxVR4CkNEMOefyUi7ZpQ:22 a=A-tYh6_xkEhJBr09wb0_:22
X-Proofpoint-ORIG-GUID: THTw5diInl4x8bNc3R74EmPp3f_Dbhxl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1NyBTYWx0ZWRfX2FznY+4lxHOl
 rlppN6lPdq5ENwgNGBnm196/mqgK1rzTAwCJ0eYckg9AjEt9Q9ZhvMVoQ6ojCmQnOtg521xnukI
 81qHYNcOxEg2BEE0A487HHr53Fyl9mQ=
X-Proofpoint-GUID: THTw5diInl4x8bNc3R74EmPp3f_Dbhxl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1NyBTYWx0ZWRfX7GUow0N2p6UA
 b4WyJekUtWi822AC59/Ks0gUwgeT/PxbrNwDsTz75a7lw7+2NaQVsHTSz1U9eUU1zqV3U3r5Jld
 hmCLx2pof9otyofYJEWkM4+1c9Zl4ssUsdYRWpJpnmzHSyo93wqO8gnHVRNyw+Z1BLrewFxQqDe
 WO7euF2b5XHT9KDcQZ9RJ9IqNHfwv4hJCfZQcXGKdUmtj8dI6M3Oo4QB9k7IGYrVrufIDnNT5Fu
 5e131QwoRDTXgxs866L+ZUCqtW26AHF6iM05U1Aa201emB5zoACQBbFXhQ7q59/CSBgMBjDPkEx
 bJMUYLSsLxYCRb//AVDzvobD6wkWoqXuSqu4HhoJ8H/DnFEiQbAXo/YTiMDcg0=
X-JNJ: AAAAAAABKSvi5vsSZrtQ11wN1p9KauWaJVsHsZVe9Sz3w8C37LaQSTVAE82Pfg2iX7ex1D
 9tnNQV5TJOupEej/zTgePKt7jPsvNLNnJggylylhUIvxNufh8E0pmuES94/HiomI1SaoO6
 MpMGG9YWIkkFb1rDPEusbY3e91TLNcSKTbQWCb/NdStwvGgQMzxKrBpT7NmdjLSl0KYMKH
 EoC/+6gFN6jop35X+IexkY0UbLWHP09h9fY47v42QxAdNIL9IIgXRGrbjWNDFa5q+O7Knn
 c3PfEq/FdukxpLAfFXBwwJxQhQhZVK0I9qY2TlCgc2oIHRr9PJ28bZ9OvOgGXzkGU2WjMz
 GfYADCc+0+jD31C6nozmvjUiQjD7BOj9xjcX9ayXHgxvn/MT+OSbWY0v85vCl0WP+p6rf7
 KEmTpy8cIspA0znw/NxtwQXeFzg24qT6eSpmvm4n4CjVO06+nuCVwyjavkrLNWF2P2cYnU
 IkeFRPqniPGsNhI1EDEHBEUGShqVs4gN6hgsq/kQid8y32GLLdHajKGmgXF0LWSLUdyxnB
 YNGKy88Y9kP5eMFxgu7t7jUCcjrYBG/sk+HiOvMWLFr5BEq2avO0QIVHIuGnIu0IN6GZwU
 XWpaLk/9ADAYB6uyn9b6xqF9+l9MpQl6AMl/F03C+2uoyBdl/UJDNfWNXpNkv4YsRUilgn
 dPn8FFKJtQtZSDxROtzG5pUTFDwbnflmiEpzMZ25VALxViLR8AEyfwbWdK25xw9btElFMO
 RG2lfB983UgTVBbaryjE8Ae8zzA4dIkgZ6qObOQZVx9C2F7mC8QrBID9mj/fu+ON39UxAN
 khIBbMv1T1CTNykojgnHlcT+sedcCHyvU9lglp57+prNHv4HzgMvLy+7By5F2kOQhRtQyi
 pNFa1mD46XBXu46yxzUye9e4aDD5Uc8iRGtAvIEsRCaB1+RliILkn7sp+l10msn9jJlBlh
 6B+ji8fzHUVZ6+HAbIuxIbZKHmzMkXiaODoSZDJPBkg8UVCOZJCr4r3IiPKP7DhsDBhiq0
 f2n+XlpEuqCmcdrdJG1THGIBoqAfQQPwwnJVizuH1pQgc9VWtAogvPXEeYMup2tHmaa8KW
 C6qUUmX1XP8F4x4AzpZJBCINb5grisa+4Z8WVBV2hKVUBbd3hSFLu2uELOXitYdWLbMSHo
 Vc8Dwp5U4IS2V+HpStjno1MFTsVxG6ApoNnpiSfZYrz57o/VvuPDKEImKRR6Mz8sZoj9YE
 en0kO8AOIBia+K1yOThLEcgsoGeT3PF9ybLnA5udAx40kBnp+Hk2a9pzRBE01sMDgN4Dy+
 GnD/Go7fyDrvS4/HaL0nVuTCRS2wYqgTzHjoks//PhxaKhfKhf+TWRdkxaMdjP51LMFfg=

trie_free() starts at the root each time it looks for a leaf to
free. This makes teardown quadratic in the worst case. For a single
path covering all prefixes from /0 through /2048, it takes over two
million node visits to free 2,049 nodes.

Matt Fleming previously reported long teardown times for large LPM
tries and proposed a recursive walk. Alexei Starovoitov suggested
saving the traversal state between iterations.

Only nodes with two children need to be revisited. Once we descend
into the left subtree, we no longer need the pointer to it. Use
child[0] to link these nodes into a stack of pending right subtrees.

Free nodes with one child as we descend. After freeing a leaf, pop
the next node from the stack, if any, save its right child and free
the node. Continue the walk at the saved child.

This brings teardown down to O(n) time with O(1) auxiliary space,
without recursion or additional allocations.

Link: https://lore.kernel.org/bpf/20250616095532.47020-1-matt@readmodwrite.com/
Link: https://lore.kernel.org/bpf/CAADnVQJp-AtrRj_XESbE5TUj6_dGNDwpRWwu2vEHv1HGOb4Fdw@mail.gmail.com/
Link: https://lore.kernel.org/bpf/CAGis_TXJH9cXNe=mveV0cCGiebXy5uJNd7ibCbaPcOsbjDt+kw@mail.gmail.com/
Signed-off-by: Roman Kvasnytskyi <roman@kvasnytskyi.net>
---
 kernel/bpf/lpm_trie.c | 51 +++++++++++++++++++------------------------
 1 file changed, 22 insertions(+), 29 deletions(-)

diff --git a/kernel/bpf/lpm_trie.c b/kernel/bpf/lpm_trie.c
index 72084ac79abe22853a7dfb1424681cd977669cba..3c72d4c5b656ea19737d94021c040d36df3f78d9 100644
--- a/kernel/bpf/lpm_trie.c
+++ b/kernel/bpf/lpm_trie.c
@@ -620,42 +620,35 @@ static struct bpf_map *trie_alloc(union bpf_attr *attr)
 static void trie_free(struct bpf_map *map)
 {
 	struct lpm_trie *trie = container_of(map, struct lpm_trie, map);
-	struct lpm_trie_node __rcu **slot;
-	struct lpm_trie_node *node;
+	struct lpm_trie_node *node, *left, *right, *pending = NULL;
 
-	/* Always start at the root and walk down to a node that has no
-	 * children. Then free that node, nullify its reference in the parent
-	 * and start over.
+	/* Only nodes with two children need to be revisited. Once we
+	 * descend into the left subtree, reuse child[0] to link nodes
+	 * whose right subtrees are still pending. No readers remain
+	 * at this point.
 	 */
+	node = rcu_dereference_protected(trie->root, 1);
+	while (node) {
+		left = rcu_dereference_protected(node->child[0], 1);
+		right = rcu_dereference_protected(node->child[1], 1);
+		if (left && right) {
+			RCU_INIT_POINTER(node->child[0], pending);
+			pending = node;
+			node = left;
+			continue;
+		}
 
-	for (;;) {
-		slot = &trie->root;
-
-		for (;;) {
-			node = rcu_dereference_protected(*slot, 1);
-			if (!node)
-				goto out;
-
-			if (rcu_access_pointer(node->child[0])) {
-				slot = &node->child[0];
-				continue;
-			}
-
-			if (rcu_access_pointer(node->child[1])) {
-				slot = &node->child[1];
-				continue;
-			}
+		bpf_mem_cache_raw_free(node);
+		node = left ?: right;
+		if (!node && pending) {
+			struct lpm_trie_node *parent = pending;
 
-			/* No bpf program may access the map, so freeing the
-			 * node without waiting for the extra RCU GP.
-			 */
-			bpf_mem_cache_raw_free(node);
-			RCU_INIT_POINTER(*slot, NULL);
-			break;
+			pending = rcu_dereference_protected(parent->child[0], 1);
+			node = rcu_dereference_protected(parent->child[1], 1);
+			bpf_mem_cache_raw_free(parent);
 		}
 	}
 
-out:
 	bpf_mem_alloc_destroy(&trie->ma);
 	bpf_map_area_free(trie);
 }

base-commit: 54e3802a0d7f58b8f0c0a79a58d01814961da899
