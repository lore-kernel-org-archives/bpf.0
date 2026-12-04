Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398327;
	b=N4M6IrmDvReLShcrxSh3+WqK8xTGB9uQ/EyjwCi9+M0hTjyJy3jxLzQ8bjR4CHtqCBiN
	 P2VCKoib0yC0PDw00ZkG4vLVKLTtr2tlJ7mFHWP1gy9BhzUIvtT8j6792HDnW6XWTm417
	 E5vNDlnMVfIQ1WybRhTL5bmvc1FeZ1Gy4RAdeKluIF3/dZq6oPMQ7QqAlDn+s42zk6OPD
	 KONW68tlTg9wdMWEIQUjaSb9VdiaEWrgvXr9m2WiM6p+AE/Q0ShfhjpI5p0izBpHulK80
	 UyHLBkaZqmEeUdJHB3BvidDkG4AZtR1HVrn8PJJ7VG94N0ZeAmfBqyiOw5Er/rkokDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398327;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gB190Ws59HbTXWNFeHU8So7sTozYW3zRGtL5q69pV6c=;
	b=wfWDpUsrD4j2DB6vc5xkzjqbdEjn3Hzn16izcxXnoF/H5GJL0U7tynBIiu8HrhPO/cfN
	 1SeRZm7d2W9hmETi0tMSVKbUf2smUpl5nP1dEZ5QrpZfnsPuL5gS8u8Wnuj6baDLL+WPM
	 hU3ZMg3OLUSsPpL1MPSrXnCGwmY59INAvfvxvr+Hf8n/dpAaybHKWUTlXe0fUzgiTM5Xx
	 NjqHNRnmzz7qPTNYroEsVnQhBXq/qnPhj7IkDgf1g1TicYKrUDJEjn3YyYD3zJ7QY67zB
	 6wFp8oTtdmDzQXwXWpm/HBB42V0s/YlOGFRaTOJZe9+5R9LX39y7iCnoLRU3RPmpYrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BKf+JP1Y;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04CC6606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 15:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04CC6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BKf+JP1Y
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYZOl742768;
	Fri, 4 Dec 2026 15:31:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=gB190Ws59HbTXWNFeHU8So7sTozYW3zRGtL5q69pV
	6c=; b=BKf+JP1YuW+r4F2RzOn4sSL8MdgIGKp1+a0egILWT27FZONREMm8L45Ua
	IEu7XBC2tktGii/Sol3fjPHA7cUyvHnyn8J9dppRrm+xT3Fef8KOJHPMDQEUaCt0
	G+RN5WA6+8DOnnxjxln8rmRxKQQvy6ghu+gsBwqYG+xTHFWlvMobMUPmrIozGKU9
	fYef1OXfdwzFKoSrohPU4EbCHIodMcYtmA6a3WJXckviaHU2ZJZHHe/aryXwEmwJ
	t6gsjd8wcHdoGx+614qnuhSpGbKRD7OAOe0wo6t09uqrTDpLDXz9he3ilW4kQkbS
	qe7Wn9sO1q1e1xP0forTonApOi8OA==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgctj05-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 15:31:49 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYVxW1530417;
	Fri, 4 Dec 2026 15:31:48 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajskjjm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 15:31:48 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4FVlDh20382362
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 15:31:47 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1DABF58056;
	Fri,  4 Dec 2026 15:31:47 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E1F785803F;
	Fri,  4 Dec 2026 15:31:44 +0000 (GMT)
Received: from thinkpad-p1.damusercontent.com (unknown [9.111.60.145])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 15:31:44 +0000 (GMT)
From: Maxim Khmelevskii <max@linux.ibm.com>
To: Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>
Cc: bpf@vger.kernel.org, Ilya Leoshkevich <iii@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH bpf-next v2] selftests/bpf: Fix flaky refcount asserts in map_kptr_race
Date: Fri,  4 Dec 2026 16:31:30 +0100
Message-ID: <20261204153138.31801-2-max@linux.ibm.com>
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
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 7q7ulOJUTwqZw_-tKkxql08JxrvNskTZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MCBTYWx0ZWRfX5W5ANkq7lTaZ
 OU0oGKoPW+85o0uEps5VcGPzLStrvENhhiCnv+2B7wUg/l1e9NkpmtClqJUv9YdGB/T4+azoMmR
 MtB2ziQ/Z9CBRD37K4WOM8qSPbd9tAS00aKfaq3qCZValLwLf4cW0t/tdvTR7gIjhiImejYu9ZC
 BHte7qMsTgCTHajwsQ1Z1fkF+EG5ZKsAiPOujIrMcR/pZc1fhDooIWYmlhz7Z0yoJEDQKM5L5MY
 mKZdMkVzStBsYDMiyVcq9znxclmYmv2+RgXUonLsFPC2zH3DKfV7A4pGDhea6IWxMdfvRIdzAjE
 cMbE9px2yUbSZGI/Ihi6JRK5Ci98CRyzwD2hXBdR3KWULqoCek90IorFhtC3AIJFN94yJGi4W8V
 OVhq/dhgQ5Msjbmh+5u4UW5qISJop95mfX4LTACbzXGnk/E9kpR9XiFjoUxJZlKCg/tIJGwhbBw
 dkixTb4N+ZXQPeFE6bA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MCBTYWx0ZWRfX3L8Yj6hz2QGK
 SWNiTp+/UfoKlphBy1VdfOOvIo0/81B+3IAZ1JlUl/fRdsCH6HIim+3Oony5LGLkIp33RZLZSnA
 UxAOhvU9ivr5/9icNUDTlDlPxj+tBE0=
X-Authority-Analysis: v=2.4 cv=AdkkjHXG c=1 sm=1 tr=0 ts=6b12dce5 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=R-auyYIeKg7cDhcxKrEA:9
X-Proofpoint-GUID: 7q7ulOJUTwqZw_-tKkxql08JxrvNskTZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 suspectscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040060

bpf_testmod shares objects across tests; prog_test_struct that holds
cnt.refs.counter is one of them. Refcounter release is deferred behind
an RCU grace period, so it may still be pending when this test asserts.
Add a new test prog which attaches to bpf_kfunc_call_test_release and
checks the reference counter. If the ref counter is 1, it indicates
that all references were released. Use the new prog to wait until the
references are released.

Fixed tests:
 - test_htab_leak
 - test_percpu_htab_leak
 - test_sk_ls_leak

Reported-by: Ilya Leoshkevich <iii@linux.ibm.com>
Reviewed-by: Ilya Leoshkevich <iii@linux.ibm.com>
Signed-off-by: Maxim Khmelevskii <max@linux.ibm.com>
---
 .../selftests/bpf/prog_tests/map_kptr_race.c  | 28 +++++++++++++++++++
 .../selftests/bpf/progs/map_kptr_race.c       |  9 ++++++
 2 files changed, 37 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/map_kptr_race.c b/tools/testing/selftests/bpf/prog_tests/map_kptr_race.c
index 506ed55e8528..e6dd71c80a73 100644
--- a/tools/testing/selftests/bpf/prog_tests/map_kptr_race.c
+++ b/tools/testing/selftests/bpf/prog_tests/map_kptr_race.c
@@ -28,6 +28,22 @@ static int read_refs(struct map_kptr_race *skel)
 	return skel->bss->num_of_refs;
 }
 
+static void wait_for_refs(struct map_kptr_race *skel)
+{
+	__u64 timeout = 5ULL * 1000 * 1000 * 1000;
+	__u64 start = get_time_ns();
+
+	/* At least one bpf_kfunc_call_test_release call is needed after
+	 * kfunc_test_release is attached, otherwise refs_settled
+	 * might never be set.
+	 */
+	read_refs(skel);
+	while (!READ_ONCE(skel->bss->refs_settled) &&
+	       get_time_ns() - start < timeout) {
+		usleep(1000);
+	}
+}
+
 static void test_htab_leak(void)
 {
 	LIBBPF_OPTS(bpf_test_run_opts, opts,
@@ -63,6 +79,9 @@ static void test_htab_leak(void)
 	watcher->links.htab_map_free = bpf_program__attach(watcher->progs.htab_map_free);
 	if (!ASSERT_OK_PTR(watcher->links.htab_map_free, "attach fexit"))
 		goto out_watcher;
+	watcher->links.kfunc_test_release = bpf_program__attach(watcher->progs.kfunc_test_release);
+	if (!ASSERT_OK_PTR(watcher->links.kfunc_test_release, "attach kfunc_test_release"))
+		goto out_watcher;
 
 	map_kptr_race__destroy(skel);
 	skel = NULL;
@@ -73,6 +92,7 @@ static void test_htab_leak(void)
 		sched_yield();
 
 	ASSERT_EQ(watcher->bss->map_freed, 1, "map_freed");
+	wait_for_refs(watcher);
 	ASSERT_EQ(read_refs(watcher), 2, "htab refcount");
 
 out_watcher:
@@ -124,6 +144,9 @@ static void test_percpu_htab_leak(void)
 	watcher->links.htab_map_free = bpf_program__attach(watcher->progs.htab_map_free);
 	if (!ASSERT_OK_PTR(watcher->links.htab_map_free, "attach fexit"))
 		goto out_watcher;
+	watcher->links.kfunc_test_release = bpf_program__attach(watcher->progs.kfunc_test_release);
+	if (!ASSERT_OK_PTR(watcher->links.kfunc_test_release, "attach kfunc_test_release"))
+		goto out_watcher;
 
 	map_kptr_race__destroy(skel);
 	skel = NULL;
@@ -134,6 +157,7 @@ static void test_percpu_htab_leak(void)
 		sched_yield();
 
 	ASSERT_EQ(watcher->bss->map_freed, 1, "map_freed");
+	wait_for_refs(watcher);
 	ASSERT_EQ(read_refs(watcher), 2, "percpu_htab refcount");
 
 out_watcher:
@@ -185,6 +209,9 @@ static void test_sk_ls_leak(void)
 	watcher->links.sk_map_free = bpf_program__attach(watcher->progs.sk_map_free);
 	if (!ASSERT_OK_PTR(watcher->links.sk_map_free, "attach fexit"))
 		goto out_watcher;
+	watcher->links.kfunc_test_release = bpf_program__attach(watcher->progs.kfunc_test_release);
+	if (!ASSERT_OK_PTR(watcher->links.kfunc_test_release, "attach kfunc_test_release"))
+		goto out_watcher;
 
 	map_kptr_race__destroy(skel);
 	skel = NULL;
@@ -195,6 +222,7 @@ static void test_sk_ls_leak(void)
 		sched_yield();
 
 	ASSERT_EQ(watcher->bss->map_freed, 1, "map_freed");
+	wait_for_refs(watcher);
 	ASSERT_EQ(read_refs(watcher), 2, "sk_ls refcount");
 
 out_watcher:
diff --git a/tools/testing/selftests/bpf/progs/map_kptr_race.c b/tools/testing/selftests/bpf/progs/map_kptr_race.c
index f6f136cd8f60..fafe4dc88b39 100644
--- a/tools/testing/selftests/bpf/progs/map_kptr_race.c
+++ b/tools/testing/selftests/bpf/progs/map_kptr_race.c
@@ -37,6 +37,7 @@ int sk_ls_leak_done;
 int target_map_id;
 int map_freed;
 const volatile int nr_cpus;
+int refs_settled;
 
 SEC("tc")
 int test_htab_leak(struct __sk_buff *skb)
@@ -178,6 +179,14 @@ int BPF_PROG(sk_map_free, struct bpf_map *map)
 	return 0;
 }
 
+SEC("fexit/bpf_kfunc_call_test_release")
+int BPF_PROG(kfunc_test_release, struct prog_test_ref_kfunc *p)
+{
+	if (p->cnt.refs.counter == 1)
+		refs_settled = 1;
+	return 0;
+}
+
 SEC("syscall")
 int count_ref(void *ctx)
 {
-- 
2.56.1

