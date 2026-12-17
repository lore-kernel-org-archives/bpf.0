Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528436;
	b=IsRguEf9/B9p6wwjDqh38inY7aw1lfcK08F0qMo3EWPngE0yR2ktawyEYWK9mNce6tKM
	 8sV7H36LeIMYslhlwvucmXmeLnMtRMVy3e4eaJCCbQqDsQ/EM5D+q97Q61BBAu4nf26qC
	 FB63pq/Dm8ET/1CA4U22OYen8dJIGSFKKKjrZEA/XH+3MouniOYjcVN2Nbk3OyPST01VG
	 pgBCEXA/dfNyZ39sbL51Yay4xfCKnRcLnCdv3uijNmW0QgoqVhQJJC+9A6xf2ZVSMqpwR
	 LvY1RTtZgy5bfaKnCY+Sm7IXf+ooSzCwph8e6MWsRuagQXAzBtg9f2qwRwFSkn2jQbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=KuLvPkuc/mns+8+Bp9ky87bSTRiil4z2Bu6xNNYqoV0=;
	b=b9xhZDuuJDBm90p7yaPLOc8e0SEe9HeDce5kQK1LLj9oJVQWe1OLW2uPNeAI52yQ8nQs
	 eL7+4l9b4usR1/gutWOAqnwrI9yKzSkcKfs0ybdt35Whk4KBtkImYd25F47m8KPbQO6by
	 GVSTmSsZI9L3X0fMf9eLH9gsgK/Vby/BV+6G2ocFZyE0UYCvX4Fe+ZZdq7Dpqay5sc8ya
	 vJvMxwpV+JEhs2helF+iBw7yRFsJ681ykN328r+RJAF5unb7kldEtiHtadH8+FKO4grj3
	 xwg6/gJswIj9bfpP5hqHLfDrWTkcY0Z7ZnGBQQtUpVyFH0N8gLCZAOWnI9DNkVxTVUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0dz6IbF;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C298606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C298606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0dz6IbF
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5601f4d41eeso14084191cf.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528435; x=1798133235; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KuLvPkuc/mns+8+Bp9ky87bSTRiil4z2Bu6xNNYqoV0=;
        b=b0dz6IbF//0zBX+jwfh82GkVoEoO/kVDGOBAw+Uydgb0mObQAf2c8AdqEEPVDbJfCA
         RtuBerpYCzWP+E0rVhNw8nJmfx0VUKrWqrUSvQMfLZSk/dXz0CzOwoAMkV34yPK2wkG6
         tncEOD3JF4IIyjGXeqYUHyxVEvl6bGBjPTARID/A381+3jWTVJ1P5ojs2UHG9JM3ERoH
         3YeXn1TETsPb0/LzEOxJVcRfKrRYPmRjsCd6Dp854iZ7b/+a6tDPnm8sntkWpLG79Nh5
         q2rF0ruWDHL0HvwvSIa7ZOxDkVnuwoFqOiwTiM0KWXAKwQRPaf53fKoMO2b07/yaLPFe
         nlNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528435; x=1798133235;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KuLvPkuc/mns+8+Bp9ky87bSTRiil4z2Bu6xNNYqoV0=;
        b=g7u8QVahiKmEiHuNgMpC3ZfNhAxccTmNTKBzXTEfsL0unYJN5d2+Ju7ewkKZcH88k1
         N+na+zdS9CPSaRQZmZXMUuXQ3ep02Q5AzAKY5VojY8UPCbfRdgsf6MCa7OHrex3UYE1N
         a+slwXfvLaOw3teLfmGmaNi16h+IOIn0ccvYnA7uvbacUv4wcj0paVlVxz/AmFhVfS5Y
         mfJHGKNJACgY/9u+GOFWShznPRkIAVg3Oz4myL3y8YV8k61+Iu5xcYQ9jIqkh6CGTPk0
         zPpU4veDpZeyFYGttmiRi5owx1PjP2meSKCxaSA+j7m7Btm477TE49sueCakPIPuOy04
         VZHQ==
X-Forwarded-Encrypted: i=1; AL+hErHNlG0ANwyS6oWtsPnC0T6+exPiEQ92ScDM8Jzm5Aj1GSFmy6bGsInFEzhvTvR5TWbmYCE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtBDH8N893DTVkD0SqU13ToFd8rUVW7KX+ci+c1sVVtQFGUoZr
	4SJHsfZSFXxkGzpWUFKtXirQEU/RQSfwpDNP4grCBNiu4eAio1UsnRSmTqv9FaI6CmA=
X-Gm-Gg: AZFdTZfLOfk+aa8pQK18Mpaw0A9iEjgkXOAYNnzZvv61yXaFbUoiEHvoxDsEbaQmywj
	U7Q9rp07x1oMi++lpgtRH/SFVhZAXCLW3U0mx9gnpq78YghnlbQ++/YqqShGy3Xwd+5Syk0A/cu
	hDSYtQKjJ4kmuwUz71O3rNLwcX4KTkFPIFwa3lHljLh5QCT++/ZKM+YPr/d2J6BrUTI16lyf5WE
	4+SAQySG8HdyewRze+LFN2j72L4LJJ15U49bcetjqm58ubJbGBOTDFAt0Z2A3m51GxcL6mbCivd
	8xVShUI28QwhFhRI6KPUQohNugnkZZfBxcGs4N71ruDRRiQRjd8+/+smLpCP2XsofaiB96jRLHu
	SFd2qdJgUZVg5USYgNZSQUnHyThdJ3xnzy2AkVz8WuKN/IG2/eF/4nec5qjnXQal/+ZRJ5/R520
	ISbkDJKk6ja5xX6fossnXPPxEkZrMTue6kA8fSQtmpWYcLp0FtVSvBXYe1thieydcdSfEAeY09w
	J8+Igiw2fInjaPvA0rOZgS6ejhnQLtwSXVZcnWtNDfEwZcVfo/p0QsjHGLRp3qMTVmRpEMbZ4Gh
	XAJGQEjTjuzv/Txn+DUVDdQChORfBfKrZHnrJMLeSw==
X-Received: by 2002:ac8:5744:0:b0:536:48e4:680f with SMTP id d75a77b69052e-56050a26907mr38957711cf.30.1797528435045;
        Thu, 17 Dec 2026 09:27:15 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:48::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0e58c2sm48956671cf.28.2026.12.17.09.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:27:14 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Date: Thu, 17 Dec 2026 09:26:49 -0800
Subject: [PATCH bpf-next v2 6/6] selftests/bpf: Test sk storage lookups
 during TCP transmit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sk_storage_prefetch-v2-6-20d342ea2f4f@meta.com>
References: <20261217-sk_storage_prefetch-v2-0-20d342ea2f4f@meta.com>
In-Reply-To: <20261217-sk_storage_prefetch-v2-0-20d342ea2f4f@meta.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Andrii Nakryiko <andrii@kernel.org>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Jakub Kicinski <kuba@kernel.org>, 
 Neal Cardwell <ncardwell@google.com>, daniel@iogearbox.net, 
 kernel-team@meta.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>, bpf@vger.kernel.org, 
 netdev@vger.kernel.org
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797528419; l=6492;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=SaLOsts7SWuX/uz/ck6SCXnSKhIgljcI6uzdnm0yczU=;
 b=eF295iUvEgJLTIN3lW3ojO3gdR8My1EAmXP+dXTn+jN8+TlQkVo2ZkCByN6cPFmNIkt/HVgET
 olnxD36UrKlCLHQTVhAxZJsBHF7iNqfakVncbxqeCAltBCsbuwisL5K
X-Developer-Key: i=yatsenko@meta.com; a=ed25519;
 pk=1zCUBXUa66KmzfjNsG8YNlMj2ckPdqBPvFq2ww3/YaA=

From: Mykyta Yatsenko <yatsenko@meta.com>

The transmit hooks read the storage and the elements of a socket while
another thread can delete them. Test this under traffic, so that KASAN
and lockdep can find a use-after-free or a lock problem.

A cgroup egress program looks up two sk storage maps on each packet,
while user space deletes the elements of the client socket. Then the
test frees the maps under traffic and loads them again.

Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
---
 .../selftests/bpf/prog_tests/sk_storage_xmit.c     | 153 +++++++++++++++++++++
 .../testing/selftests/bpf/progs/sk_storage_xmit.c  |  46 +++++++
 2 files changed, 199 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/sk_storage_xmit.c b/tools/testing/selftests/bpf/prog_tests/sk_storage_xmit.c
new file mode 100644
index 0000000000000..47d494eb9ad05
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/sk_storage_xmit.c
@@ -0,0 +1,153 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026 Meta Platforms, Inc. and affiliates. */
+
+#define _GNU_SOURCE
+#include <sched.h>
+#include <pthread.h>
+#include <test_progs.h>
+#include "network_helpers.h"
+#include "sk_storage_xmit.skel.h"
+
+/* Round trips in each phase: the hint needs a few rounds of 256 transmits */
+#define NR_TRIPS	1000
+#define TIMEOUT_NS	(10ULL * 1000 * 1000 * 1000)
+
+struct pair {
+	int cli;
+	int srv;
+};
+
+static bool stop;
+static int trips;
+static int pp_err;
+
+/* A round trip sends a data segment from cli and one from srv */
+static bool round_trip(struct pair *p)
+{
+	char c = 0;
+
+	return send(p->cli, &c, 1, 0) == 1 && recv(p->srv, &c, 1, 0) == 1 &&
+	       send(p->srv, &c, 1, 0) == 1 && recv(p->cli, &c, 1, 0) == 1;
+}
+
+static void *ping_pong(void *arg)
+{
+	struct pair *p = arg;
+	cpu_set_t set;
+
+	/* Keep all transmits on one CPU, so that its slots become hot */
+	CPU_ZERO(&set);
+	CPU_SET(sched_getcpu(), &set);
+	sched_setaffinity(0, sizeof(set), &set);
+	while (!READ_ONCE(stop)) {
+		if (!round_trip(p)) {
+			WRITE_ONCE(pp_err, errno ?: EIO);
+			break;
+		}
+		WRITE_ONCE(trips, trips + 1);
+	}
+	WRITE_ONCE(stop, true);
+	return NULL;
+}
+
+static struct sk_storage_xmit *load(int cg)
+{
+	struct sk_storage_xmit *skel;
+
+	skel = sk_storage_xmit__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return NULL;
+	skel->links.egress = bpf_program__attach_cgroup(skel->progs.egress, cg);
+	if (!ASSERT_OK_PTR(skel->links.egress, "attach_cgroup")) {
+		sk_storage_xmit__destroy(skel);
+		return NULL;
+	}
+	return skel;
+}
+
+/* Delete the elements of cli for NR_TRIPS round trips, and at least once */
+static void churn(struct sk_storage_xmit *skel, struct pair *p)
+{
+	struct bpf_map *a = skel->maps.sk_a, *b = skel->maps.sk_b;
+	__u64 end = get_time_ns() + TIMEOUT_NS;
+	int done = READ_ONCE(trips) + NR_TRIPS;
+	int deleted = 0;
+
+	while (!READ_ONCE(stop) && get_time_ns() < end &&
+	       (READ_ONCE(trips) < done || !deleted)) {
+		deleted += !bpf_map__delete_elem(a, &p->cli, sizeof(p->cli), 0);
+		deleted += !bpf_map__delete_elem(b, &p->cli, sizeof(p->cli), 0);
+	}
+	ASSERT_GT(deleted, 0, "deleted");
+}
+
+static __u64 value_of(const struct bpf_map *map, int fd)
+{
+	__u64 v = 0;
+
+	ASSERT_OK(bpf_map__lookup_elem(map, &fd, sizeof(fd), &v, sizeof(v), 0),
+		  bpf_map__name(map));
+	return v;
+}
+
+static void check_values(struct sk_storage_xmit *skel, struct pair *p)
+{
+	char c = 0;
+
+	/* One more send makes the elements of cli again */
+	ASSERT_EQ(send(p->cli, &c, 1, 0), 1, "send");
+	ASSERT_EQ(recv(p->srv, &c, 1, 0), 1, "recv");
+	ASSERT_GE(value_of(skel->maps.sk_a, p->cli), 1, "sk_a value");
+	ASSERT_GE(value_of(skel->maps.sk_b, p->cli), 1, "sk_b value");
+}
+
+void serial_test_sk_storage_xmit(void)
+{
+	struct pair p = { .cli = -1, .srv = -1 };
+	struct sk_storage_xmit *skel = NULL;
+	pthread_t thread;
+	int cg, lfd;
+
+	WRITE_ONCE(stop, false);
+	WRITE_ONCE(trips, 0);
+	WRITE_ONCE(pp_err, 0);
+	cg = test__join_cgroup("/sk_storage_xmit");
+	if (!ASSERT_OK_FD(cg, "join_cgroup"))
+		return;
+	lfd = start_server(AF_INET6, SOCK_STREAM, "::1", 0, 0);
+	if (!ASSERT_OK_FD(lfd, "start_server"))
+		goto out;
+	p.cli = connect_to_fd(lfd, 0);
+	if (!ASSERT_OK_FD(p.cli, "connect_to_fd"))
+		goto out;
+	p.srv = accept(lfd, NULL, NULL);
+	if (!ASSERT_OK_FD(p.srv, "accept"))
+		goto out;
+	skel = load(cg);
+	if (!skel)
+		goto out;
+	if (!ASSERT_OK(pthread_create(&thread, NULL, ping_pong, &p),
+		       "pthread_create"))
+		goto out;
+	churn(skel, &p);
+	/* Free the maps under traffic, and load them again */
+	sk_storage_xmit__destroy(skel);
+	skel = load(cg);
+	if (skel)
+		churn(skel, &p);
+	WRITE_ONCE(stop, true);
+	pthread_join(thread, NULL);
+	ASSERT_OK(pp_err, "ping_pong");
+	ASSERT_GE(trips, 2 * NR_TRIPS, "round trips");
+	if (skel)
+		check_values(skel, &p);
+out:
+	sk_storage_xmit__destroy(skel);
+	if (p.srv >= 0)
+		close(p.srv);
+	if (p.cli >= 0)
+		close(p.cli);
+	if (lfd >= 0)
+		close(lfd);
+	close(cg);
+}
diff --git a/tools/testing/selftests/bpf/progs/sk_storage_xmit.c b/tools/testing/selftests/bpf/progs/sk_storage_xmit.c
new file mode 100644
index 0000000000000..7a46c9abadf40
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/sk_storage_xmit.c
@@ -0,0 +1,46 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026 Meta Platforms, Inc. and affiliates. */
+
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+
+char _license[] SEC("license") = "GPL";
+
+struct {
+	__uint(type, BPF_MAP_TYPE_SK_STORAGE);
+	__uint(map_flags, BPF_F_NO_PREALLOC);
+	__type(key, int);
+	__type(value, __u64);
+} sk_a SEC(".maps");
+
+struct {
+	__uint(type, BPF_MAP_TYPE_SK_STORAGE);
+	__uint(map_flags, BPF_F_NO_PREALLOC);
+	__type(key, int);
+	__type(value, __u64);
+} sk_b SEC(".maps");
+
+static __always_inline void count(void *map, struct bpf_sock *sk)
+{
+	__u64 *v;
+
+	v = bpf_sk_storage_get(map, sk, 0, BPF_SK_STORAGE_GET_F_CREATE);
+	if (v)
+		__sync_fetch_and_add(v, 1);
+}
+
+/* Its lookups mark the slots of sk_a and sk_b for the transmit hooks */
+SEC("cgroup_skb/egress")
+int egress(struct __sk_buff *skb)
+{
+	struct bpf_sock *sk = skb->sk;
+
+	if (!sk)
+		return 1;
+	sk = bpf_sk_fullsock(sk);
+	if (!sk)
+		return 1;
+	count(&sk_a, sk);
+	count(&sk_b, sk);
+	return 1;
+}

-- 
2.53.1-Meta

