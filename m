Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.152.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765200;
	b=cSaM3P1COaa/nava1Vmp1uMt1WM+ItnHdSIWuOI5kafbLDV8clnJq+SX26oRlUW8XgFU
	 5jNmf4ces2+/1Nu1aZFqKuD2mxrOklHL8HKVkWru/iHeCpIHApfEYIXQfntVJatYfVXwz
	 87CNhG2J3hSVGyVcLovX7qWEGYtO9WpnxgaxjFTaBZ2eyjZmfOpESvgam9HInSMyvHFC8
	 sW9yFKE4hbqUCPn9QyOudEDefyEGakNwww1uCkBffRqef8Ct24FaTRBqVgiwJT/OabhZu
	 xac+z+gQVTPFneRvQrXOlnIsb4vOxB9OtV4+aQozXKFQgwxgkLdtLRCTJoaL6jUmEeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765200;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BJ83dRkFNbSAC8aWP+P1bxxHJpKaQIW2FGu7OJ+JBTQ=;
	b=paU8VU1mBDxIC8l7X2NNa/fRTzwRQhouNhDEUWljaJ1PctJPl9avwH5IMUUQBBTZkh9x
	 3hvy4FBmM6X3+EnVhkHDzHUHFTppBQ5+FU7poKTA0n2J1bEtpGMV4i4it5VYQP+AUR2Ai
	 du7NPcXeBf0cnoDMaZ5WVq0fn9qPR7fWi26OkFPlyw3IXYlSjG9jcwA6bdVEABt1kIMTF
	 6waAq62oACQcdK9VwhH9jb3PLfu/iGFJqm5Xkhljjks0phYAPNU8IZEXOZ7NGd3eqnpv8
	 1mPkU7IQfw6eRaQn7M/1S8x3VLpD474dsbf9bA+InBUvKiRNM6HQIux3uc7EwGPDT2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crowdstrike.com;
	spf=pass smtp.mailfrom=crowdstrike.com;
	dkim=pass header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=default header.b=xOtHEc0R;
	arc=none smtp.remote-ip=148.163.152.16
Received: from mx0b-00206402.pphosted.com (mx0b-00206402.pphosted.com [148.163.152.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8788606A330
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 21:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8788606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=crowdstrike.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crowdstrike.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=crowdstrike.com header.i=@crowdstrike.com header.a=rsa-sha256 header.s=default header.b=xOtHEc0R
Received: from pps.filterd (m0354653.ppops.net [127.0.0.1])
	by mx0b-00206402.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HhKIo2108964;
	Tue, 8 Dec 2026 21:26:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=crowdstrike.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	default; bh=BJ83dRkFNbSAC8aWP+P1bxxHJpKaQIW2FGu7OJ+JBTQ=; b=xOtH
	Ec0R0QpfCnp299YWH9C7wSI77CO9MEgyR2ribnatDOaWiBgNatbZMvxeYPqdBzcj
	5PlcB7eyjjeljC3nmhoKdH7bYuy3Tjcn6WS5tKEJxdWZQ2hjc5St4crG5+iYepsY
	qNzHh+SIcmnbznM4PXqDI9Qzn1u56tio14MjDt0PjXbqBgTepkuESWD0iOyjModn
	uzM3XTl3Mz78mxZe6p+SL/4Jl/GUl7wEY+bx+Gt+St1u1xBEnFzbWviPPdERLv2A
	xj107u1KB0Xhj9+ctgUkrnFWzzP56plhQbylT+h4mUrnJdtyt2hrVFYnnjtfvErg
	ucQ1LpXX13uQa8UQ5w==
Received: from mail.crowdstrike.com (dragosx.crowdstrike.com [208.42.231.60] (may be forged))
	by mx0b-00206402.pphosted.com (PPS) with ESMTPS id 4je8bcmp17-7
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 21:26:29 +0000 (GMT)
Received: from LL-DJCZ134.crowdstrike.sys (10.100.11.122) by
 04WPEXCH007.crowdstrike.sys (10.100.11.74) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.53; Tue, 8 Dec 2026 21:26:28 +0000
From: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
To: <bpf@vger.kernel.org>
CC: <andrii@kernel.org>, <ast@kernel.org>, <slava.imameev@crowdstrike.com>,
        <martin.kelly@crowdstrike.com>, <linux-open-source@crowdstrike.com>,
        <jp.kobryn@crowdstrike.com>
Subject: [PATCH bpf-next 5/5] selftests/bpf: Cover BPF map create strategies and manual creation
Date: Tue, 8 Dec 2026 16:26:21 -0500
Message-ID: <20261208212621.1900721-6-andrey.grodzovsky@crowdstrike.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3OCBTYWx0ZWRfX1mvsaJ54Pne5
 lnWcWTHGweuAEQN5t6SchWr71IqVyBnBvVLXzQRFenM1wwrSoeDu9y30PgJ9SX6QCujTLlNdaZx
 BiTM64UaZncL+q+HJl94G6td1n4xLAA0mxgfV82pJ2KpRntgVpXYfNmTPqiOX0kbbJ8n/o5mFmS
 cRb3Xkq1Y4gcIBSRirFRazestdy8XVh5t7cuJ3Zc9SrEk6UmbUBAsCbNEtJ057D5dLejab1lwUR
 pTw2Uyj0eCeAoNbOCr37+YYpnF7na/gTAX/QVNAIrxmhlUcHot02R5gayIsi9fivP5dQfJKQmvA
 7h86j9iCkQuqtI61NKGWnQdbuIh50NnqWJpbvv4ksNp6UnqrsICTMwg1/l7cCjlPqOfPz36L4Jr
 xi8MOsp5hn/AUABS7Y7wtqhf4W/LyiO+3lN144K2s9EluFMceNrOHHYEhI5zU3h8lfJ+S41PIiK
 8qO7x3waIyQ7bMqY2Nw==
X-Authority-Analysis: v=2.4 cv=KKbPn1Fo c=1 sm=1 tr=0 ts=6b187605 cx=c_pps
 a=1d8vc5iZWYKGYgMGCdbIRA==:117 a=1d8vc5iZWYKGYgMGCdbIRA==:17
 a=EjBHVkixTFsA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=T2KQ53IYiC3MXPrxx8bB:22 a=GCXdLZfFv8EKBZhKOxZ5:22 a=pl6vuDidAAAA:8
 a=3DHh7QBDwQiX1jibQIMA:9 a=yUbCZjz-_4jf4V_D:21
X-Proofpoint-GUID: kEUnDmQvuH0VNyi2Nh7rdQ8WWIriWYwy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3OCBTYWx0ZWRfX9UIfdZYSCoIe
 zOQ3QfCOdlNdE1++szfk/WPrZWzOnQl/0JBf5XXc72Shh5/DZpks9rvqc7sp0iCJGmfATyrJBhi
 BoXitaoK9OgB/Z/JvJiJaLFpN69p9bZvSiG+gTbuReoXN190G/Lm
X-Proofpoint-ORIG-GUID: kEUnDmQvuH0VNyi2Nh7rdQ8WWIriWYwy
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11990
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080078

Various use cases covered by the selftests, including:

  - Promotion: a MANUAL map that an AUTO program references, also from
    a subprogram or from dead code, or that is the static slot target of
    an AUTO map-in-map, becomes AUTO and is created at load. A DISABLED
    program promotes nothing.
  - Sharing: a map shared by two MANUAL programs is created by the first
    load and then used as is by the second.
  - DISABLED maps: references are poisoned as before, and the verifier
    rejects a program that can reach one.
  - Setters: the create strategy is fixed once the object is prepared.
    An uncreated MANUAL map still takes a new max_entries until it is
    created, but its value size is fixed at prepare.
  - Queries: bpf_map__fd() returns -1 before creation and
    bpf_map__created() tells whether the map exists.
  - Pinning: bpf_map__pin() rejects an uncreated map, and
    bpf_object__pin_maps() creates the MANUAL maps it pins and skips the
    DISABLED ones.
  - gen_loader (light skeleton): an object with a MANUAL map is rejected
    with -EOPNOTSUPP, as the loader can't create a map on demand.
  - bpf_program__clone(): creates the maps of the program it clones.

Signed-off-by: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
---
 .../bpf/prog_tests/map_create_strategy.c      | 681 ++++++++++++++++++
 .../bpf/progs/test_map_create_strategy.c      | 141 ++++
 .../progs/test_map_create_strategy_progs.c    |  39 +
 3 files changed, 861 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/map_create_strategy.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_map_create_strategy.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_map_create_strategy_progs.c

diff --git a/tools/testing/selftests/bpf/prog_tests/map_create_strategy.c b/tools/testing/selftests/bpf/prog_tests/map_create_strategy.c
new file mode 100644
index 000000000000..5df8e4f7a8f8
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/map_create_strategy.c
@@ -0,0 +1,681 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <unistd.h>
+#include <test_progs.h>
+#include "test_map_create_strategy.skel.h"
+#include "test_map_create_strategy_progs.skel.h"
+#include "struct_ops_autocreate.skel.h"
+
+#define SET_MAP_STRATEGY(skel, name, strategy) \
+	ASSERT_OK(bpf_map__set_create_strategy((skel)->maps.name, \
+					       BPF_MAP_CREATE_STRATEGY_##strategy), \
+		  "set_" #name "_" #strategy)
+
+#define SET_PROG_STRATEGY(skel, name, strategy) \
+	ASSERT_OK(bpf_program__set_load_strategy((skel)->progs.name, \
+						 BPF_PROG_LOAD_STRATEGY_##strategy), \
+		  "set_" #name "_" #strategy)
+
+static void test_default_is_auto(void)
+{
+	struct test_map_create_strategy *skel;
+
+	skel = test_map_create_strategy__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	ASSERT_EQ(bpf_map__create_strategy(skel->maps.m_manual),
+		  BPF_MAP_CREATE_STRATEGY_AUTO, "m_manual_strategy_before_load");
+	ASSERT_TRUE(bpf_map__autocreate(skel->maps.m_manual),
+		    "m_manual_autocreate_before_load");
+	ASSERT_EQ(bpf_map__create_strategy(skel->maps.bss),
+		  BPF_MAP_CREATE_STRATEGY_AUTO, "bss_strategy_before_load");
+
+	if (!ASSERT_OK(test_map_create_strategy__load(skel), "skel_load"))
+		goto out;
+
+	/* Without any change libbpf creates every map at load */
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_auto), "m_auto_created");
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_shared), "m_shared_created");
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_manual), "m_manual_created");
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_unref), "m_unref_created");
+out:
+	test_map_create_strategy__destroy(skel);
+}
+
+/* Loading a MANUAL program creates the maps it references */
+static void test_manual_on_load(void)
+{
+	struct test_map_create_strategy *skel;
+	int fd;
+
+	skel = test_map_create_strategy__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	SET_PROG_STRATEGY(skel, manual_prog, MANUAL);
+	SET_MAP_STRATEGY(skel, m_shared, MANUAL);
+	SET_MAP_STRATEGY(skel, m_manual, MANUAL);
+	SET_MAP_STRATEGY(skel, m_unref, MANUAL);
+
+	if (!ASSERT_OK(test_map_create_strategy__load(skel), "skel_load"))
+		goto out;
+
+	/* auto_prog references m_shared, which makes it AUTO */
+	ASSERT_EQ(bpf_map__create_strategy(skel->maps.m_shared),
+		  BPF_MAP_CREATE_STRATEGY_AUTO, "m_shared_promoted");
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_auto), "m_auto_created");
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_shared), "m_shared_created");
+
+	/* A MANUAL map is not created at load and has no fd yet */
+	ASSERT_EQ(bpf_map__create_strategy(skel->maps.m_manual),
+		  BPF_MAP_CREATE_STRATEGY_MANUAL, "m_manual_strategy");
+	ASSERT_FALSE(bpf_map__autocreate(skel->maps.m_manual), "m_manual_autocreate");
+	ASSERT_FALSE(bpf_map__created(skel->maps.m_manual), "m_manual_not_created");
+	ASSERT_FALSE(bpf_map__created(skel->maps.m_unref), "m_unref_not_created");
+	ASSERT_EQ(bpf_map__fd(skel->maps.m_manual), -1, "m_manual_no_fd");
+
+	/* Loading manual_prog creates m_manual, which only it references */
+	ASSERT_OK(bpf_program__load(skel->progs.manual_prog), "load_manual_prog");
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_manual), "m_manual_created");
+	fd = bpf_map__fd(skel->maps.m_manual);
+	ASSERT_GE(fd, 0, "m_manual_fd");
+
+	/* The map is a real one, the program embeds its fd */
+	ASSERT_OK(bpf_map_update_elem(fd, &(__u32){0}, &(__u64){0}, 0),
+		  "update_m_manual");
+
+	/* A map nobody references stays uncreated */
+	ASSERT_FALSE(bpf_map__created(skel->maps.m_unref), "m_unref_not_created");
+out:
+	test_map_create_strategy__destroy(skel);
+}
+
+/* Two programs that share a MANUAL map create it once */
+static void test_shared(void)
+{
+	struct test_map_create_strategy *skel;
+	struct bpf_map_info info1 = {}, info2 = {};
+	__u32 len1 = sizeof(info1), len2 = sizeof(info2);
+
+	skel = test_map_create_strategy__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	SET_PROG_STRATEGY(skel, auto_prog, DISABLED);
+	SET_PROG_STRATEGY(skel, manual_prog, MANUAL);
+	SET_PROG_STRATEGY(skel, manual_prog2, MANUAL);
+	SET_MAP_STRATEGY(skel, m_shared, MANUAL);
+	SET_MAP_STRATEGY(skel, m_manual, MANUAL);
+
+	if (!ASSERT_OK(test_map_create_strategy__load(skel), "skel_load"))
+		goto out;
+
+	/* Only disabled or manual programs reference them: nothing is created */
+	ASSERT_FALSE(bpf_map__created(skel->maps.m_shared), "m_shared_not_created");
+	ASSERT_FALSE(bpf_map__created(skel->maps.m_manual), "m_manual_not_created");
+
+	if (!ASSERT_OK(bpf_program__load(skel->progs.manual_prog), "load_manual_prog"))
+		goto out;
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_shared), "m_shared_created");
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_manual), "m_manual_created");
+	if (!ASSERT_OK(bpf_map_get_info_by_fd(bpf_map__fd(skel->maps.m_shared),
+					      &info1, &len1), "info_before"))
+		goto out;
+
+	/* The second program finds the maps created and reuses them */
+	if (!ASSERT_OK(bpf_program__load(skel->progs.manual_prog2), "load_manual_prog2"))
+		goto out;
+	if (!ASSERT_OK(bpf_map_get_info_by_fd(bpf_map__fd(skel->maps.m_shared),
+					      &info2, &len2), "info_after"))
+		goto out;
+	ASSERT_EQ(info1.id, info2.id, "m_shared_same_map");
+out:
+	test_map_create_strategy__destroy(skel);
+}
+
+/* A DISABLED map is never created, and bpf_map__create() refuses it */
+static void test_disabled(void)
+{
+	struct test_map_create_strategy *skel;
+
+	skel = test_map_create_strategy__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	SET_MAP_STRATEGY(skel, m_manual, DISABLED);
+	/* AUTO to DISABLED, like bpf_program__set_autoload(prog, false) */
+	ASSERT_OK(bpf_map__set_autocreate(skel->maps.m_unref, false),
+		  "autocreate_false_m_unref");
+	ASSERT_EQ(bpf_map__create_strategy(skel->maps.m_unref),
+		  BPF_MAP_CREATE_STRATEGY_DISABLED, "m_unref_disabled");
+
+	if (!ASSERT_OK(test_map_create_strategy__load(skel), "skel_load"))
+		goto out;
+
+	ASSERT_FALSE(bpf_map__created(skel->maps.m_manual), "m_manual_not_created");
+	ASSERT_FALSE(bpf_map__created(skel->maps.m_unref), "m_unref_not_created");
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_auto), "m_auto_created");
+
+	ASSERT_EQ(bpf_map__create(skel->maps.m_manual), -EINVAL, "create_disabled");
+	ASSERT_FALSE(bpf_map__created(skel->maps.m_manual), "m_manual_still_not_created");
+out:
+	test_map_create_strategy__destroy(skel);
+}
+
+/* bpf_map__create() creates a map nothing references, and does it once */
+static void test_explicit_create(void)
+{
+	struct test_map_create_strategy *skel;
+	struct bpf_map_info info1 = {}, info2 = {};
+	__u32 len1 = sizeof(info1), len2 = sizeof(info2);
+
+	skel = test_map_create_strategy__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	SET_MAP_STRATEGY(skel, m_unref, MANUAL);
+
+	/* Before the object is prepared there is no BTF to create a map with */
+	ASSERT_EQ(bpf_map__create(skel->maps.m_unref), -EINVAL, "create_before_load");
+
+	if (!ASSERT_OK(test_map_create_strategy__load(skel), "skel_load"))
+		goto out;
+
+	ASSERT_FALSE(bpf_map__created(skel->maps.m_unref), "m_unref_not_created");
+	ASSERT_OK(bpf_map__create(skel->maps.m_unref), "create_m_unref");
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_unref), "m_unref_created");
+	if (!ASSERT_OK(bpf_map_get_info_by_fd(bpf_map__fd(skel->maps.m_unref),
+					      &info1, &len1), "info_before"))
+		goto out;
+
+	/*
+	 * A second creation would keep the fd number, since the new map is
+	 * dup'ed onto the same placeholder fd, so compare the map ids
+	 */
+	ASSERT_OK(bpf_map__create(skel->maps.m_unref), "create_again");
+	if (!ASSERT_OK(bpf_map_get_info_by_fd(bpf_map__fd(skel->maps.m_unref),
+					      &info2, &len2), "info_after"))
+		goto out;
+	ASSERT_EQ(info1.id, info2.id, "m_unref_same_map");
+out:
+	test_map_create_strategy__destroy(skel);
+}
+
+static void test_setters(void)
+{
+	struct test_map_create_strategy *skel;
+	struct bpf_map_info info = {};
+	__u32 len = sizeof(info);
+
+	skel = test_map_create_strategy__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	/* autocreate(false) disables the map, whatever its create strategy is */
+	SET_MAP_STRATEGY(skel, m_manual, MANUAL);
+	ASSERT_OK(bpf_map__set_autocreate(skel->maps.m_manual, false),
+		  "autocreate_false");
+	ASSERT_EQ(bpf_map__create_strategy(skel->maps.m_manual),
+		  BPF_MAP_CREATE_STRATEGY_DISABLED, "disabled");
+	ASSERT_OK(bpf_map__set_autocreate(skel->maps.m_manual, true),
+		  "autocreate_true");
+	ASSERT_EQ(bpf_map__create_strategy(skel->maps.m_manual),
+		  BPF_MAP_CREATE_STRATEGY_AUTO, "auto_again");
+
+	/* Invalid create strategies */
+	ASSERT_EQ(bpf_map__set_create_strategy(skel->maps.m_manual, 3), -EINVAL,
+		  "invalid_strategy");
+	ASSERT_EQ(bpf_map__set_create_strategy(skel->maps.bss,
+					       BPF_MAP_CREATE_STRATEGY_MANUAL),
+		  -EINVAL, "internal_map_manual");
+
+	SET_MAP_STRATEGY(skel, m_unref, MANUAL);
+
+	if (!ASSERT_OK(test_map_create_strategy__load(skel), "skel_load"))
+		goto out;
+
+	/* The create strategy can't change once the object is loaded */
+	ASSERT_EQ(bpf_map__set_create_strategy(skel->maps.m_manual,
+					       BPF_MAP_CREATE_STRATEGY_DISABLED),
+		  -EBUSY, "set_after_load");
+	ASSERT_EQ(bpf_map__create_strategy(skel->maps.m_manual),
+		  BPF_MAP_CREATE_STRATEGY_AUTO, "strategy_unchanged");
+
+	/* An uncreated MANUAL map takes new attributes until it is created */
+	ASSERT_OK(bpf_map__set_max_entries(skel->maps.m_unref, 4),
+		  "set_max_entries_after_load");
+	/* but its value layout is fixed once the object is prepared */
+	ASSERT_EQ(bpf_map__set_value_size(skel->maps.m_unref, 16), -EBUSY,
+		  "set_value_size_after_load");
+
+	if (!ASSERT_OK(bpf_map__create(skel->maps.m_unref), "create_m_unref"))
+		goto out;
+	if (!ASSERT_OK(bpf_map_get_info_by_fd(bpf_map__fd(skel->maps.m_unref),
+					      &info, &len), "m_unref_info"))
+		goto out;
+	ASSERT_EQ(info.max_entries, 4, "m_unref_max_entries");
+	ASSERT_EQ(info.value_size, sizeof(__u64), "m_unref_value_size");
+
+	/* Once created, the map can't change anymore */
+	ASSERT_EQ(bpf_map__set_max_entries(skel->maps.m_unref, 8), -EBUSY,
+		  "set_max_entries_after_create");
+out:
+	test_map_create_strategy__destroy(skel);
+}
+
+/* A disabled AUTO program does not promote the MANUAL map it references */
+static void test_auto_prog_disabled(void)
+{
+	struct test_map_create_strategy *skel;
+
+	skel = test_map_create_strategy__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	/* Only manual_prog, a manual program, references m_shared now */
+	SET_PROG_STRATEGY(skel, manual_prog, MANUAL);
+	SET_PROG_STRATEGY(skel, auto_prog, DISABLED);
+	SET_MAP_STRATEGY(skel, m_shared, MANUAL);
+
+	if (!ASSERT_OK(test_map_create_strategy__load(skel), "skel_load"))
+		goto out;
+
+	/* A disabled program doesn't promote the maps it references */
+	ASSERT_EQ(bpf_map__create_strategy(skel->maps.m_shared),
+		  BPF_MAP_CREATE_STRATEGY_MANUAL, "m_shared_stays_manual");
+	ASSERT_FALSE(bpf_map__created(skel->maps.m_shared), "m_shared_not_created");
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_auto), "m_auto_created");
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_manual), "m_manual_created");
+
+	/* m_shared is the only map of manual_prog that isn't created yet */
+	ASSERT_OK(bpf_program__load(skel->progs.manual_prog), "load_manual_prog");
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_shared), "m_shared_created");
+out:
+	test_map_create_strategy__destroy(skel);
+}
+
+/* A MANUAL slot target of an AUTO map-in-map is promoted and created at load */
+static void test_map_in_map_slots(void)
+{
+	struct test_map_create_strategy *skel;
+	struct bpf_map_info info = {};
+	__u32 key = 0, id = 0, len = sizeof(info);
+	int err;
+
+	skel = test_map_create_strategy__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	/* The outer map is created at load, and so are its slot targets */
+	ASSERT_EQ(bpf_map__set_create_strategy(skel->maps.m_outer,
+					       BPF_MAP_CREATE_STRATEGY_MANUAL),
+		  -EINVAL, "static_slot_outer_manual");
+	SET_MAP_STRATEGY(skel, m_inner, MANUAL);
+
+	if (!ASSERT_OK(test_map_create_strategy__load(skel), "skel_load"))
+		goto out;
+
+	ASSERT_EQ(bpf_map__create_strategy(skel->maps.m_inner),
+		  BPF_MAP_CREATE_STRATEGY_AUTO, "m_inner_promoted");
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_inner), "m_inner_created");
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_outer), "m_outer_created");
+
+	err = bpf_map__lookup_elem(skel->maps.m_outer, &key, sizeof(key),
+				   &id, sizeof(id), 0);
+	if (!ASSERT_OK(err, "lookup_slot"))
+		goto out;
+	err = bpf_map_get_info_by_fd(bpf_map__fd(skel->maps.m_inner), &info, &len);
+	if (!ASSERT_OK(err, "get_m_inner_info"))
+		goto out;
+	ASSERT_EQ(id, info.id, "slot_holds_m_inner");
+out:
+	test_map_create_strategy__destroy(skel);
+}
+
+#define PIN_DIR "/sys/fs/bpf/map_create_strategy"
+
+/* bpf_object__pin_maps() creates the MANUAL maps it pins and skips DISABLED ones */
+static void test_pin(void)
+{
+	struct test_map_create_strategy *skel;
+	struct bpf_map *map;
+
+	skel = test_map_create_strategy__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	SET_PROG_STRATEGY(skel, manual_prog, MANUAL);
+	SET_MAP_STRATEGY(skel, m_manual, MANUAL);
+	SET_MAP_STRATEGY(skel, m_unref, DISABLED);
+
+	if (!ASSERT_OK(test_map_create_strategy__load(skel), "skel_load"))
+		goto out;
+
+	/* An uncreated map can't be pinned on its own */
+	ASSERT_FALSE(bpf_map__created(skel->maps.m_manual), "m_manual_not_created");
+	ASSERT_EQ(bpf_map__pin(skel->maps.m_manual, PIN_DIR "/m_manual"), -EINVAL,
+		  "pin_uncreated_map");
+
+	/* Pinning all the maps creates the MANUAL ones, and skips DISABLED */
+	if (!ASSERT_OK(bpf_object__pin_maps(skel->obj, PIN_DIR), "pin_maps"))
+		goto out;
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_manual), "m_manual_created");
+	ASSERT_TRUE(bpf_map__is_pinned(skel->maps.m_manual), "m_manual_pinned");
+	ASSERT_TRUE(bpf_map__is_pinned(skel->maps.m_auto), "m_auto_pinned");
+	ASSERT_FALSE(bpf_map__created(skel->maps.m_unref), "m_unref_not_created");
+	ASSERT_FALSE(bpf_map__is_pinned(skel->maps.m_unref), "m_unref_not_pinned");
+out:
+	bpf_object__for_each_map(map, skel->obj) {
+		if (bpf_map__is_pinned(map))
+			bpf_map__unpin(map, NULL);
+	}
+	rmdir(PIN_DIR);
+	test_map_create_strategy__destroy(skel);
+}
+
+static void test_gen_loader(void)
+{
+	LIBBPF_OPTS(gen_loader_opts, opts);
+	struct test_map_create_strategy *skel;
+
+	/* Without a MANUAL map a gen_loader loads the object */
+	skel = test_map_create_strategy__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+	if (ASSERT_OK(bpf_object__gen_loader(skel->obj, &opts), "gen_loader"))
+		ASSERT_OK(bpf_object__load(skel->obj), "load_without_manual_map");
+	test_map_create_strategy__destroy(skel);
+
+	/* With one it can't, as it doesn't create maps on demand */
+	skel = test_map_create_strategy__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+	if (!ASSERT_OK(bpf_object__gen_loader(skel->obj, &opts), "gen_loader"))
+		goto out;
+	SET_MAP_STRATEGY(skel, m_manual, MANUAL);
+	ASSERT_EQ(bpf_object__load(skel->obj), -EOPNOTSUPP,
+		  "load_with_manual_map");
+out:
+	test_map_create_strategy__destroy(skel);
+}
+
+static void test_set_type(void)
+{
+	struct test_map_create_strategy *skel;
+
+	skel = test_map_create_strategy__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	/* A MANUAL map can't become a map type that must be created at load */
+	SET_MAP_STRATEGY(skel, m_manual, MANUAL);
+	ASSERT_EQ(bpf_map__set_type(skel->maps.m_manual, BPF_MAP_TYPE_ARENA),
+		  -EINVAL, "manual_to_arena");
+	ASSERT_EQ(bpf_map__set_type(skel->maps.m_manual, BPF_MAP_TYPE_STRUCT_OPS),
+		  -EINVAL, "manual_to_struct_ops");
+	ASSERT_OK(bpf_map__set_type(skel->maps.m_manual, BPF_MAP_TYPE_HASH),
+		  "manual_to_hash");
+
+	test_map_create_strategy__destroy(skel);
+}
+
+static void test_struct_ops(void)
+{
+	struct struct_ops_autocreate *skel;
+
+	skel = struct_ops_autocreate__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	ASSERT_EQ(bpf_map__set_create_strategy(skel->maps.testmod_1,
+					       BPF_MAP_CREATE_STRATEGY_MANUAL),
+		  -EINVAL, "struct_ops_map_manual");
+	/* The "?" section makes this map DISABLED, not MANUAL */
+	ASSERT_EQ(bpf_map__create_strategy(skel->maps.optional_map),
+		  BPF_MAP_CREATE_STRATEGY_DISABLED, "optional_map_disabled");
+
+	struct_ops_autocreate__destroy(skel);
+}
+
+/*
+ * A program array with a static slot can't be MANUAL, is created at load, and
+ * its slot holds tail_prog
+ */
+static void test_prog_array(void)
+{
+	struct test_map_create_strategy_progs *skel;
+	struct bpf_prog_info info = {};
+	__u32 key = 0, id = 0, len = sizeof(info);
+
+	skel = test_map_create_strategy_progs__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+	ASSERT_EQ(bpf_map__set_create_strategy(skel->maps.m_progs,
+					       BPF_MAP_CREATE_STRATEGY_MANUAL),
+		  -EINVAL, "static_slots_manual");
+
+	if (!ASSERT_OK(test_map_create_strategy_progs__load(skel), "skel_load"))
+		goto out;
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_progs), "m_progs_created");
+	if (!ASSERT_OK(bpf_map__lookup_elem(skel->maps.m_progs, &key, sizeof(key),
+					    &id, sizeof(id), 0), "lookup_slot"))
+		goto out;
+	if (!ASSERT_OK(bpf_prog_get_info_by_fd(bpf_program__fd(skel->progs.tail_prog),
+					       &info, &len), "get_tail_prog_info"))
+		goto out;
+	ASSERT_EQ(id, info.id, "slot_holds_tail_prog");
+out:
+	test_map_create_strategy_progs__destroy(skel);
+}
+
+/* A map only a subprogram references follows the program that calls it */
+static void test_subprog(void)
+{
+	struct test_map_create_strategy *skel;
+
+	/* The program is AUTO, so the map is promoted to AUTO and created at load */
+	skel = test_map_create_strategy__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	SET_PROG_STRATEGY(skel, subprog_tester_prog, AUTO);
+	SET_MAP_STRATEGY(skel, m_subprog, MANUAL);
+
+	if (ASSERT_OK(test_map_create_strategy__load(skel), "skel_load_auto")) {
+		ASSERT_EQ(bpf_map__create_strategy(skel->maps.m_subprog),
+			  BPF_MAP_CREATE_STRATEGY_AUTO, "m_subprog_promoted");
+		ASSERT_TRUE(bpf_map__created(skel->maps.m_subprog), "m_subprog_created");
+	}
+	test_map_create_strategy__destroy(skel);
+
+	/* The program is MANUAL, so the map is created when the program is loaded */
+	skel = test_map_create_strategy__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	SET_PROG_STRATEGY(skel, subprog_tester_prog, MANUAL);
+	SET_MAP_STRATEGY(skel, m_subprog, MANUAL);
+
+	if (!ASSERT_OK(test_map_create_strategy__load(skel), "skel_load_manual"))
+		goto out;
+
+	ASSERT_FALSE(bpf_map__created(skel->maps.m_subprog), "m_subprog_not_created");
+	ASSERT_OK(bpf_program__load(skel->progs.subprog_tester_prog),
+		  "load_subprog_tester_prog");
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_subprog), "m_subprog_created_on_load");
+out:
+	test_map_create_strategy__destroy(skel);
+}
+
+/* The programs that share a map decide together whether it is created at load */
+static void test_shared_disabled(void)
+{
+	struct test_map_create_strategy *skel;
+
+	skel = test_map_create_strategy__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	SET_PROG_STRATEGY(skel, mix_auto_prog, AUTO);
+	SET_PROG_STRATEGY(skel, mix_manual_prog, MANUAL);
+	SET_PROG_STRATEGY(skel, mix_dis_prog, DISABLED);
+	SET_MAP_STRATEGY(skel, m_auto_dis, MANUAL);
+	SET_MAP_STRATEGY(skel, m_manual_dis, MANUAL);
+
+	if (!ASSERT_OK(test_map_create_strategy__load(skel), "skel_load"))
+		goto out;
+
+	/*
+	 * An AUTO program promotes the MANUAL map it references to AUTO, the
+	 * disabled one does not matter
+	 */
+	ASSERT_EQ(bpf_map__create_strategy(skel->maps.m_auto_dis),
+		  BPF_MAP_CREATE_STRATEGY_AUTO, "m_auto_dis_promoted");
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_auto_dis), "m_auto_dis_created");
+
+	/* A disabled program doesn't promote a map a manual program shares */
+	ASSERT_EQ(bpf_map__create_strategy(skel->maps.m_manual_dis),
+		  BPF_MAP_CREATE_STRATEGY_MANUAL, "m_manual_dis_stays_manual");
+	ASSERT_FALSE(bpf_map__created(skel->maps.m_manual_dis),
+		     "m_manual_dis_not_created");
+
+	/* m_manual_dis is the only map of mix_manual_prog */
+	ASSERT_OK(bpf_program__load(skel->progs.mix_manual_prog), "load_mix_manual_prog");
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_manual_dis), "m_manual_dis_created");
+out:
+	test_map_create_strategy__destroy(skel);
+}
+
+/* The references to a DISABLED map are poisoned */
+static void test_poison(void)
+{
+	struct test_map_create_strategy *skel;
+
+	/* Dead code: the program loads, the map is never created */
+	skel = test_map_create_strategy__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	SET_PROG_STRATEGY(skel, dead_prog, AUTO);
+	SET_MAP_STRATEGY(skel, m_dead, DISABLED);
+	SET_MAP_STRATEGY(skel, m_live, MANUAL);
+
+	if (ASSERT_OK(test_map_create_strategy__load(skel), "load_dead_code")) {
+		ASSERT_FALSE(bpf_map__created(skel->maps.m_dead), "m_dead_not_created");
+		/* A reference in dead code still makes an AUTO program create the map */
+		ASSERT_EQ(bpf_map__create_strategy(skel->maps.m_live),
+			  BPF_MAP_CREATE_STRATEGY_AUTO, "m_live_promoted");
+		ASSERT_TRUE(bpf_map__created(skel->maps.m_live), "m_live_created");
+		ASSERT_GE(bpf_map__fd(skel->maps.m_live), 0, "m_live_fd");
+	}
+	test_map_create_strategy__destroy(skel);
+
+	/* Reachable code: the verifier rejects the program */
+	skel = test_map_create_strategy__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	SET_PROG_STRATEGY(skel, mix_auto_prog, AUTO);
+	SET_MAP_STRATEGY(skel, m_auto_dis, DISABLED);
+
+	ASSERT_ERR(test_map_create_strategy__load(skel), "load_reachable_ref");
+	test_map_create_strategy__destroy(skel);
+}
+
+/* Maps created for a program that fails to load stay created */
+static void test_load_fail(void)
+{
+	struct test_map_create_strategy *skel;
+
+	skel = test_map_create_strategy__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	/* A reference to a DISABLED map is rejected by the verifier */
+	SET_PROG_STRATEGY(skel, mix_dis_prog, MANUAL);
+	SET_MAP_STRATEGY(skel, m_auto_dis, MANUAL);
+	SET_MAP_STRATEGY(skel, m_manual_dis, DISABLED);
+
+	if (!ASSERT_OK(test_map_create_strategy__load(skel), "skel_load"))
+		goto out;
+
+	ASSERT_FALSE(bpf_map__created(skel->maps.m_auto_dis), "m_auto_dis_not_created");
+	ASSERT_ERR(bpf_program__load(skel->progs.mix_dis_prog), "load_fails");
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_auto_dis), "m_auto_dis_stays_created");
+out:
+	test_map_create_strategy__destroy(skel);
+}
+
+/* bpf_program__clone() creates the maps of a program that isn't loaded */
+static void test_clone(void)
+{
+	struct test_map_create_strategy *skel;
+	int fd;
+
+	skel = test_map_create_strategy__open();
+	if (!ASSERT_OK_PTR(skel, "skel_open"))
+		return;
+
+	SET_PROG_STRATEGY(skel, manual_prog, MANUAL);
+	SET_PROG_STRATEGY(skel, auto_prog, DISABLED);
+	SET_MAP_STRATEGY(skel, m_shared, MANUAL);
+	SET_MAP_STRATEGY(skel, m_manual, MANUAL);
+
+	if (!ASSERT_OK(bpf_object__prepare(skel->obj), "prepare"))
+		goto out;
+
+	ASSERT_FALSE(bpf_map__created(skel->maps.m_manual), "m_manual_not_created");
+	fd = bpf_program__clone(skel->progs.manual_prog, NULL);
+	if (!ASSERT_GE(fd, 0, "clone"))
+		goto out;
+	close(fd);
+
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_shared), "m_shared_created");
+	ASSERT_TRUE(bpf_map__created(skel->maps.m_manual), "m_manual_created");
+
+	/* The program can still be loaded, now that its maps exist */
+	ASSERT_OK(bpf_program__load(skel->progs.manual_prog), "load_after_clone");
+out:
+	test_map_create_strategy__destroy(skel);
+}
+
+void test_map_create_strategy(void)
+{
+	if (test__start_subtest("default_is_auto"))
+		test_default_is_auto();
+	if (test__start_subtest("manual_on_load"))
+		test_manual_on_load();
+	if (test__start_subtest("shared"))
+		test_shared();
+	if (test__start_subtest("disabled"))
+		test_disabled();
+	if (test__start_subtest("explicit_create"))
+		test_explicit_create();
+	if (test__start_subtest("setters"))
+		test_setters();
+	if (test__start_subtest("auto_prog_disabled"))
+		test_auto_prog_disabled();
+	if (test__start_subtest("map_in_map_slots"))
+		test_map_in_map_slots();
+	if (test__start_subtest("pin"))
+		test_pin();
+	if (test__start_subtest("gen_loader"))
+		test_gen_loader();
+	if (test__start_subtest("set_type"))
+		test_set_type();
+	if (test__start_subtest("struct_ops"))
+		test_struct_ops();
+	if (test__start_subtest("prog_array"))
+		test_prog_array();
+	if (test__start_subtest("subprog"))
+		test_subprog();
+	if (test__start_subtest("shared_disabled"))
+		test_shared_disabled();
+	if (test__start_subtest("poison"))
+		test_poison();
+	if (test__start_subtest("load_fail"))
+		test_load_fail();
+	if (test__start_subtest("clone"))
+		test_clone();
+}
diff --git a/tools/testing/selftests/bpf/progs/test_map_create_strategy.c b/tools/testing/selftests/bpf/progs/test_map_create_strategy.c
new file mode 100644
index 000000000000..bb164481284f
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_map_create_strategy.c
@@ -0,0 +1,141 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+
+#define TEST_MAP(name)					\
+	struct {					\
+		__uint(type, BPF_MAP_TYPE_ARRAY);	\
+		__uint(max_entries, 1);			\
+		__type(key, __u32);			\
+		__type(value, __u64);			\
+	} name SEC(".maps")
+
+#define TOUCH(map)						\
+	do {							\
+		__u32 key = 0;					\
+		__u64 *val = bpf_map_lookup_elem(&(map), &key);	\
+								\
+		if (val)					\
+			*val += 1;				\
+	} while (0)
+
+/* Referenced by auto_prog */
+TEST_MAP(m_auto);
+/* Referenced by auto_prog and manual_prog */
+TEST_MAP(m_shared);
+/* Referenced by manual_prog only */
+TEST_MAP(m_manual);
+/* Not referenced by any program */
+TEST_MAP(m_unref);
+/* Referenced by a subprogram of subprog_tester_prog */
+TEST_MAP(m_subprog);
+/* Referenced by mix_auto_prog and mix_dis_prog */
+TEST_MAP(m_auto_dis);
+/* Referenced by mix_manual_prog and mix_dis_prog */
+TEST_MAP(m_manual_dis);
+/* Referenced by code of dead_prog that never runs */
+TEST_MAP(m_dead);
+/* Referenced by the same code of dead_prog, but not disabled */
+TEST_MAP(m_live);
+
+/* Slot target of m_outer, not referenced by any program */
+struct inner_map {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, __u64);
+} m_inner SEC(".maps");
+
+/* Map-in-map with a static slot */
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY_OF_MAPS);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__array(values, struct inner_map);
+} m_outer SEC(".maps") = {
+	.values = {
+		[0] = &m_inner,
+	},
+};
+
+/* The only global in .bss, which makes the object have a .bss internal map */
+int bss_var;
+
+/* In .rodata, so the verifier sees a constant 0 and the code behind it is dead */
+const volatile bool use_dead;
+
+static __noinline void touch_subprog(void)
+{
+	TOUCH(m_subprog);
+}
+
+SEC("raw_tp/sys_enter")
+int auto_prog(const void *ctx)
+{
+	TOUCH(m_auto);
+	TOUCH(m_shared);
+	bss_var++;
+	return 0;
+}
+
+SEC("?raw_tp/sys_enter")
+int manual_prog(const void *ctx)
+{
+	TOUCH(m_shared);
+	TOUCH(m_manual);
+	return 0;
+}
+
+/*
+ * Same maps as manual_prog, in the other order. With identical bodies GCC
+ * emits this program as a call to manual_prog, which libbpf rejects.
+ */
+SEC("?raw_tp/sys_enter")
+int manual_prog2(const void *ctx)
+{
+	TOUCH(m_manual);
+	TOUCH(m_shared);
+	return 0;
+}
+
+SEC("?raw_tp/sys_enter")
+int subprog_tester_prog(const void *ctx)
+{
+	touch_subprog();
+	return 0;
+}
+
+SEC("?raw_tp/sys_enter")
+int mix_auto_prog(const void *ctx)
+{
+	TOUCH(m_auto_dis);
+	return 0;
+}
+
+SEC("?raw_tp/sys_enter")
+int mix_manual_prog(const void *ctx)
+{
+	TOUCH(m_manual_dis);
+	return 0;
+}
+
+SEC("?raw_tp/sys_enter")
+int mix_dis_prog(const void *ctx)
+{
+	TOUCH(m_auto_dis);
+	TOUCH(m_manual_dis);
+	return 0;
+}
+
+SEC("?raw_tp/sys_enter")
+int dead_prog(const void *ctx)
+{
+	if (use_dead) {
+		TOUCH(m_live);
+		TOUCH(m_dead);
+	}
+	return 0;
+}
+
+char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/test_map_create_strategy_progs.c b/tools/testing/selftests/bpf/progs/test_map_create_strategy_progs.c
new file mode 100644
index 000000000000..dd5aa2ed4383
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_map_create_strategy_progs.c
@@ -0,0 +1,39 @@
+// SPDX-License-Identifier: GPL-2.0
+
+/*
+ * A separate file from test_map_create_strategy.c. The test_gen_loader subtest
+ * loads the object built from that file with a gen_loader, and a gen_loader
+ * can't load a program array with a static slot.
+ */
+
+#include <linux/bpf.h>
+#include <bpf/bpf_helpers.h>
+
+int tail_prog(struct __sk_buff *skb);
+
+/* Program array with a static slot */
+struct {
+	__uint(type, BPF_MAP_TYPE_PROG_ARRAY);
+	__uint(max_entries, 1);
+	__uint(key_size, sizeof(__u32));
+	__array(values, void (void));
+} m_progs SEC(".maps") = {
+	.values = {
+		[0] = (void *)&tail_prog,
+	},
+};
+
+SEC("tc")
+int tail_prog(struct __sk_buff *skb)
+{
+	return 1;
+}
+
+SEC("tc")
+int main_prog(struct __sk_buff *skb)
+{
+	bpf_tail_call(skb, &m_progs, 0);
+	return 0;
+}
+
+char _license[] SEC("license") = "GPL";
-- 
2.34.1

