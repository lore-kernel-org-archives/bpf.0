Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.148.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765200;
	b=Vd4dArMluPLjUpJtk+xFszqUmKfhpT5qbIUgEELX8awVgMwKxa8D2gG4HHPOOIxMzlQj
	 OfjpOYutFaLRwVCTrWjSbi17g8vEbZn4nAWr12HAzQRKPxCz0EM/VTvZDFQ46yYiDhqKw
	 sWHUuby7bUn6opEipVwNIDnGpRKOStBKCMKUqJSsIpDCpSA9vlksXmdLrBCWKkQdWAYsP
	 q1EuXI5d1GA8ijFrHoO+pTvylJ56rtZPDNWS1C4EIP7g94jE78G56fGMIuheNUmjhYdnW
	 nKba/vknXEu+U7Hz8rqJg/Qw69V0Taw7DueST8mVQG3sLuD/L4832zu1cQ3RxbfELPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765200;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8UmUxwsCe10aJoNpUsk6Hze6HeK531kR+BaxZY2Bub4=;
	b=V6Wyz3AZvRyAHYZ/G63Z8C8OZgbQaKSjRGjZefOxfujrY5wTt0WhnFhFfqW/iWDZi3uo
	 AIZo86fXeNyRI9sFtZM+BIQ7pDsGl7IlR5huEK0xZzsfaCzqoevtXlrZ/5aBZ8DyjCYj6
	 8bvybIlkxFGKTflLI2Jgw1DBe7dW7EwmZkUFk6VvOm5dWH2Fu/Bltih5f8onKY8FWRJS4
	 DbREd8reiAJeYjxPi1T/nQR6h8UPCV31UrK/jyWQMZTfP3m0eIcaq+J/Nmw91QRr/ZGDr
	 BhLOfnf7EM7nDBhZOKZ93npiZq9AhicCI6c5Q0sMLWvbnwHrT+1mVJnhUbDQpGtnJyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crowdstrike.com;
	spf=pass smtp.mailfrom=crowdstrike.com;
	dkim=pass header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=default header.b=hGqlvAju;
	arc=none smtp.remote-ip=148.163.148.77
Received: from mx0a-00206402.pphosted.com (mx0a-00206402.pphosted.com [148.163.148.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FEAB606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 21:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FEAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=crowdstrike.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crowdstrike.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=default header.b=hGqlvAju
Received: from pps.filterd (m0354650.ppops.net [127.0.0.1])
	by mx0a-00206402.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HlVjH706960;
	Tue, 8 Dec 2026 21:26:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=crowdstrike.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	default; bh=8UmUxwsCe10aJoNpUsk6Hze6HeK531kR+BaxZY2Bub4=; b=hGql
	vAjuNE8Xvi2nYKasUHqu/lojscgYhri+Q5/5+lpkZeil3eTOJa2x55qRehflmu/j
	UCY4s7U5e4GMdEld0rnPtf0o/m1IUd/kJ2Th/qSlgVbR8w2lLe1EpuavyWm7Fvrv
	PNUyA+tCcyozbyB9ENSKApr9gkSnsL5XkZLVrsl6Ofa+uNcQyuf119ax8pEJSSVN
	Zy0ONyBeuKfzlCejf1SEXLOv5ZwO6gOkwSoJnHQgRhiqD3YaQQ+Q3Ew54ZzWMF+8
	vvmZEFVs7apQHAMgC7q1DFQCHwxZ1Zb7mh2KkiydQa2rA2GJlctn4Ko/TuHpaQ2K
	/fnBjF7YnUI3Az8Wpw==
Received: from mail.crowdstrike.com (dragosx.crowdstrike.com [208.42.231.60] (may be forged))
	by mx0a-00206402.pphosted.com (PPS) with ESMTPS id 4je8cxvhfu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 21:26:25 +0000 (GMT)
Received: from LL-DJCZ134.crowdstrike.sys (10.100.11.122) by
 04WPEXCH007.crowdstrike.sys (10.100.11.74) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.53; Tue, 8 Dec 2026 21:26:23 +0000
From: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
To: <bpf@vger.kernel.org>
CC: <andrii@kernel.org>, <ast@kernel.org>, <slava.imameev@crowdstrike.com>,
        <martin.kelly@crowdstrike.com>, <linux-open-source@crowdstrike.com>,
        <jp.kobryn@crowdstrike.com>
Subject: [PATCH bpf-next 1/5] libbpf: Reject bpf_map__set_type() on maps with static slots
Date: Tue, 8 Dec 2026 16:26:17 -0500
Message-ID: <20261208212621.1900721-2-andrey.grodzovsky@crowdstrike.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208212621.1900721-1-andrey.grodzovsky@crowdstrike.com>
References: <20261208212621.1900721-1-andrey.grodzovsky@crowdstrike.com>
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
Content-Type: text/plain
X-ClientProxiedBy: 04WPEXCH016.crowdstrike.sys (10.100.11.68) To
 04WPEXCH007.crowdstrike.sys (10.100.11.74)
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3OCBTYWx0ZWRfXw9hBVLoLxpuB
 3SJHhWY9zpDYcRwI/U4mq/3QzxkjzeJhDOcoUa2UwvHxhHnit6TgDmaFmtGRO61heEVTaSh1HHb
 zIUI0sUnsAtuUKIX0jQzjZ9+8ILHfEUjibPamLpWOoyoqyes1Z4jRqUXg36WvwowRlnhW0PP28Z
 U6v966DvmcEm+Y9/VzZXnPHKTcxPmRT6mE4rXzJz9NYCCJf0VRi/w79+CbJRewnZCqgC5yfbbrn
 sqEHw4rYJjzYWefQkQOHmNobsvO5qwF831dG46WbTgaoba4bIrRaTj5nda0OcCc1Dt3MT8PehgH
 hh5TnZ7wu4bXA0hgflBc1Ov0fwbG1OJ6jgM+ii3fqwLbflElM3OkgclyGV+3Nzw4qURMmoszmg1
 y0KnN3norixSu0+pU3ezsx9rzgZvp76gdQz3uNyeTQTSqb0IZapyEG+xorN+LQI7UCeXWzrLgE/
 wcUwYCU7eSz+GGZ5eew==
X-Authority-Analysis: v=2.4 cv=b9wncdGx c=1 sm=1 tr=0 ts=6b187601 cx=c_pps
 a=1d8vc5iZWYKGYgMGCdbIRA==:117 a=1d8vc5iZWYKGYgMGCdbIRA==:17
 a=EjBHVkixTFsA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=T2KQ53IYiC3MXPrxx8bB:22 a=t04HzT_fAfAF5W-3wVZy:22 a=pl6vuDidAAAA:8
 a=SHcyWr51bbW6DgQpWrMA:9
X-Proofpoint-ORIG-GUID: uiP1QMAAh_WMIUZ5YBqmig-GHaQ1RQo8
X-Proofpoint-GUID: uiP1QMAAh_WMIUZ5YBqmig-GHaQ1RQo8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3OCBTYWx0ZWRfX0UGoH+P1wlUl
 zN/qryZprgTiEIuFe6dR++V5FcUd/jBNOVcMdD8GW0GiXqqeOe0WZV7w8wOY4aWyIlkm17QoWfu
 st2MWXFK9ZmKfWtjnLtKT3ekEiQ6KpAIV21U1XoQf0vdgNUmTEdM
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11990
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 adultscore=0 clxscore=1015
 malwarescore=0 lowpriorityscore=0 spamscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080078

A map with static slots, a map-in-map or a program array initialized
with .values, keeps them in init_slots as struct bpf_map pointers or
struct bpf_program pointers, depending on the map type when the ELF
relocations are collected. The slots are consumed by
init_map_in_map_slots() or init_prog_array_slots(), picked by the map
type when the map is created.

bpf_map__set_type() lets the type change in between, so an
ARRAY_OF_MAPS with static slots turned into a PROG_ARRAY makes libbpf
read a struct bpf_map as a struct bpf_program, and the other way round.

Return -EINVAL for a map with static slots, and cover it in
btf_map_in_map.

Fixes: 341ac5ffc4bd ("libbpf: Support static initialization of BPF_MAP_TYPE_PROG_ARRAY")
Signed-off-by: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
---
 tools/lib/bpf/libbpf.c                        |  3 +++
 .../selftests/bpf/prog_tests/btf_map_in_map.c | 24 +++++++++++++++++++
 2 files changed, 27 insertions(+)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 4fc5cbdd5a5b..70f74d0b6459 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -12144,6 +12144,9 @@ int bpf_map__set_type(struct bpf_map *map, enum bpf_map_type type)
 {
 	if (map_is_created(map))
 		return libbpf_err(-EBUSY);
+	/* The static slots point to maps or to programs, depending on the type. */
+	if (map->init_slots_sz)
+		return libbpf_err(-EINVAL);
 	map->def.type = type;
 	return 0;
 }
diff --git a/tools/testing/selftests/bpf/prog_tests/btf_map_in_map.c b/tools/testing/selftests/bpf/prog_tests/btf_map_in_map.c
index f66ceccd7029..f2cbb97bd8e6 100644
--- a/tools/testing/selftests/bpf/prog_tests/btf_map_in_map.c
+++ b/tools/testing/selftests/bpf/prog_tests/btf_map_in_map.c
@@ -130,6 +130,27 @@ static void test_diff_size(void)
 	test_btf_map_in_map__destroy(skel);
 }
 
+/*
+ * The static slots of outer_arr point to maps, which a program array would
+ * take for programs.
+ */
+static void test_set_type_static_slots(void)
+{
+	struct test_btf_map_in_map *skel;
+	int err;
+
+	skel = test_btf_map_in_map__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	err = bpf_map__set_type(skel->maps.outer_arr, BPF_MAP_TYPE_PROG_ARRAY);
+	ASSERT_EQ(err, -EINVAL, "set_type_static_slots");
+	ASSERT_EQ(bpf_map__type(skel->maps.outer_arr), BPF_MAP_TYPE_ARRAY_OF_MAPS,
+		  "outer_arr_type_unchanged");
+
+	test_btf_map_in_map__destroy(skel);
+}
+
 void test_btf_map_in_map(void)
 {
 	if (test__start_subtest("lookup_update"))
@@ -137,4 +158,7 @@ void test_btf_map_in_map(void)
 
 	if (test__start_subtest("diff_size"))
 		test_diff_size();
+
+	if (test__start_subtest("set_type_static_slots"))
+		test_set_type_static_slots();
 }
-- 
2.34.1

