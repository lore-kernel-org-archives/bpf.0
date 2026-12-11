Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992522;
	b=bldV0uipwUW05/EVRpcnR8DPCrqCMMkgVKr0aJQaZdlL7EhMoyap1loVseKnnX+gzFwH
	 bx1NisStBXtLasDQ1nQKecnF07i2DFp8XmoDVGhC8t3oXVOgZi07ORmbAyFarotGGBlZg
	 f9H71iVN4gtSwy1eYv7wQh8pUdJP5HhTixGITBsQ7o0VW44Ajnz1390rCb5zLDeFklf96
	 napYRlwFbSeQxC68x5uQhSfp5NwhKQWOml9/HRRdZ7jbET5Ru+0Omf1t8NRMeWeLkOHx4
	 U6x66FulEmcuHmbRFP9Elr+tm/fx3m74nODff4UEqrKMUhtSNsPO8UkwFHm5dcdeCjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bpHadQgNGcm30H8wvrATibSNezzrhT1hJaeAvdlUG3k=;
	b=T2nMCiVytr1uubLL8Bv3YulRYcTASHzCY4OTr3j2S/qgIUs28lIXDQgKBvSodLi87h3O
	 uZgrrZkQ3ohv/DL6CzFQqSgO6MJv4yXyWCfg94tNydrFCCOHiiYBnnXuQYyTVXSY3hwuG
	 D5SeONBTT75loOmIEhyPTdfNVUS9gDuwovm/3JTDto5okFblASihv7QbJWwanarvfmJc8
	 cKGYfDs5DdzamWIRhj9ckHN8rDDXHSqkFDF7NNpTCSFK2F+IYNQB/g+E8Ptkuo+4oy2N8
	 /NrQe5yzAg79U6qHs02jJgp5TNQrgmeVU242IrAJ4Sa+eQexY3YmeXgM1IRXzpmGhww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=TBPJWlE4;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5842F606A32F
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5842F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=TBPJWlE4
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso555885f8f.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992520; x=1797597320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bpHadQgNGcm30H8wvrATibSNezzrhT1hJaeAvdlUG3k=;
        b=TBPJWlE4mNgzRxCphywPQsQYWPsvppNw9YcZJF6E0zbArJyrTzVX1Dm5tSu3jhev2Y
         NBcAJMefVwAlN1KUcfk+Dbzkg6oLn93pWL1WidMZlpsAtwgC56kcrOSFokqVeq1Yzi89
         9ibf+UI7G9i2mFWirr5upWF4NDg7IgKcGJ45LHsrTAharcT9IfGBoXXht2U5jh9cypaf
         HfywRae/MaUFCeeXRvb8lEqf7fP2qonfbCEctILwnP5nCcKFTVAO8TncYVScxz5bDq8H
         SsVQD1iElzIuZ7JCQFYrw8qeWjLQ2gpCdfojGTVXUqwkdECgvE6uiI66F1MgkicCZMfy
         WXhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992520; x=1797597320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bpHadQgNGcm30H8wvrATibSNezzrhT1hJaeAvdlUG3k=;
        b=WC6Udj6mbcqU3f1RkGUQWrOFrMUq5nVoCV8qPMYdL1JMlie0nPy4LBdKQEAeQ/ra63
         XH+QV16sQp0MmhnrNzGNPkheYcgJk33hk6MQDnGnVSQkK66kDmi9vWlmII60TbJjFIOe
         RqrjebGP6yRTzQwHtlsih/GF35iOgNPNEhBWbl9e+Fs5JK856bsvvAkdwII9IlGOo4NP
         m3vxZzCmLGPatZ7yLoBRMeYFImC7iC1OOuE58azRBW8lP5Nk9THeDezLKjw6ErHewwfp
         8Fwoj4UJjITXYZeoI+TkHvK3agLEUNfUPoOHW+k8X3Vim7tk84GN6KpXr6OHOaUKKFBl
         2QLg==
X-Gm-Message-State: APuU4Z/RZsyCNjxrWhRR5zcI+GH1zYh/XYME0LlGskZlZzP7HbXt16i3
	gMeXewf4im0dDNRtJrzmnfzKAVpZZyy5MqWvj97vgrtJXbY6ySwpywzjQs4qWP9suHRc6LtKgk0
	S5Lgx1Qs=
X-Gm-Gg: AZFdTZfLeKu+qK+31eD3+uKVznvJMzNdKJg0F2n6luWMKumPmcuvD+wJpBqoLPWZP6I
	TvhSI1FInOFT3zgOuRiRzQIPk3Dj/JooA+5PzSd2PLya9w7c6Ku3ScAMZhEhU9mw5EEUTdOYlux
	Gn//4qz1WOCF/OQORJd3MAq8WKMTZdglbPYDxnnSG4luIugsMe70pSojNdyQMrBbhWlgBsqfLcN
	ZdOqthZmXvH9Ys2y6TEL1SLWAnGkOShD++5k9TkiWTe5AppTZUzfWAJ3Ue6nXi3NqcZe2HY/qkd
	3fcbITortdg/Mn/PIt4ehIQ+V7rMDU2vRK2Hgosm9mV8FRW5F5h73Bu18tEZXxfbkmgh+5gmxKu
	+YWgkZTZvUnQouxyNvddKAmBSxO4TCu94oys0IORKS7YgWiwYia4gJDQCQ+FlztpXEFghTQlujE
	iSyNjTz9vnx84sOj8RYN3pTdFaQyzNqcnmopF4bk13DA4i3BzXVA3O3j7IWc4ZbW6XkZXzkWgpG
	565ppJBo7HiqkOa7FU9GkCVaYt5GYeEvsLhY6W9Qlk2sGBbPBjy7/DRtHSdRhc3XFRnnQl8o2o4
	U4f/X0+gT7BRd/uL3xmj0+srJaDEyEusybiJp0Aiym2VhMU3MLQ=
X-Received: by 2002:a05:600c:3ba0:b0:4bc:696:ee68 with SMTP id 5b1f17b1804b1-4bc279f8cfdmr55892175e9.7.1796992519771;
        Fri, 11 Dec 2026 04:35:19 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc27c0cb9dsm57810025e9.2.2026.12.11.04.35.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:35:18 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next 14/15] selftests/bpf: test XDP multi attachments
Date: Fri, 11 Dec 2026 14:30:43 +0200
Message-ID: <20261211123044.4037985-15-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211123044.4037985-1-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org>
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

Exercise XDP multi links in generic and native mode on a veth pair:
ordering and revision checks, XDP_NEXT and legacy verdict semantics,
link update, query output and bounds, per-member statistics, discarded
redirects, fragment length and contents, chain teardown and device
unregister.

Members record their position in the chain and count the frames they
see. Checks that a frame was dropped or not redirected send a marker
frame of another ethertype afterwards, which every member passes, and
wait for it at TC ingress. The test pins itself to one CPU, so in
generic mode both frames go through the same backlog queue and the
marker arrives only after the earlier frame was processed. Native veth
XDP uses a single receive ring and keeps the order as well. The jumbo
MTU is derived from the page size, so the linear limit of veth is
exceeded on any page size.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
Notes to Sashiko:
 - env_init() fails instead of skipping without network namespaces
   or veth. Required by the BPF selftest configs (CONFIG_VETH=y on all
   architectures); other prog_tests create veths the same way.

 .../selftests/bpf/prog_tests/xdp_multi.c      | 473 ++++++++++++++++++
 .../selftests/bpf/progs/test_xdp_multi.c      | 113 +++++
 2 files changed, 586 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/xdp_multi.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_xdp_multi.c

diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_multi.c b/tools/testing/selftests/bpf/prog_tests/xdp_multi.c
new file mode 100644
index 000000000000..3272551666e8
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/xdp_multi.c
@@ -0,0 +1,473 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <net/if.h>
+#include <sched.h>
+#include <linux/if_ether.h>
+#include <linux/if_link.h>
+#include <linux/if_packet.h>
+#include <sys/socket.h>
+#include <test_progs.h>
+#include "test_xdp_multi.skel.h"
+
+#define TEST_PROTO 0x88b5
+#define MARK_PROTO 0x88b6
+#define TEST_LEN 64
+#define TX_MAC "02:00:00:00:00:01"
+#define RX_MAC "02:00:00:00:00:02"
+
+struct xdp_multi_env {
+	struct test_xdp_multi *skel;
+	struct netns_obj *netns;
+	struct bpf_link *tc_link;
+	cpu_set_t cpus;
+	int tx_ifindex;
+	bool pinned;
+	int ifindex;
+	__u32 mode;
+	int sock;
+};
+
+static struct bpf_prog_info prog_info(const struct bpf_program *prog)
+{
+	struct bpf_prog_info info = {};
+	__u32 len = sizeof(info);
+
+	ASSERT_OK(bpf_prog_get_info_by_fd(bpf_program__fd(prog), &info, &len),
+		  "prog info");
+	return info;
+}
+
+static struct bpf_link *attach(struct xdp_multi_env *env,
+			       struct bpf_program *prog, int ifindex,
+			       __u32 flags, int relative_fd, __u64 revision)
+{
+	LIBBPF_OPTS(bpf_xdp_multi_opts, opts,
+		    .flags = flags,
+		    .relative_fd = relative_fd,
+		    .mode = env->mode,
+		    .expected_revision = revision);
+
+	return bpf_program__attach_xdp_multi(prog, ifindex, &opts);
+}
+
+static int attach_fails(struct xdp_multi_env *env, struct bpf_program *prog,
+			__u32 flags, int relative_fd, __u64 revision,
+			const char *name)
+{
+	struct bpf_link *link;
+	int err;
+
+	link = attach(env, prog, env->ifindex, flags, relative_fd, revision);
+	err = errno;
+	if (!ASSERT_ERR_PTR(link, name)) {
+		bpf_link__destroy(link);
+		return 0;
+	}
+	return err;
+}
+
+static bool wait_for(__u64 *counter, __u64 want)
+{
+	int i;
+
+	for (i = 0; i < 200; i++) {
+		if (READ_ONCE(*counter) >= want)
+			return true;
+		usleep(5000);
+	}
+	return false;
+}
+
+static void send_proto(struct xdp_multi_env *env, int len, __u16 proto)
+{
+	unsigned char dst[ETH_ALEN] = { 0x02, 0, 0, 0, 0, 0x02 };
+	unsigned char src[ETH_ALEN] = { 0x02, 0, 0, 0, 0, 0x01 };
+	static unsigned char frame[ETH_MAX_MTU];
+	struct sockaddr_ll addr = {
+		.sll_family = AF_PACKET,
+		.sll_protocol = htons(proto),
+		.sll_ifindex = env->tx_ifindex,
+		.sll_halen = ETH_ALEN,
+	};
+	int i;
+
+	memcpy(frame, dst, ETH_ALEN);
+	memcpy(frame + ETH_ALEN, src, ETH_ALEN);
+	frame[12] = proto >> 8;
+	frame[13] = proto & 0xff;
+	for (i = ETH_HLEN; i < len; i++)
+		frame[i] = i;
+	ASSERT_EQ(sendto(env->sock, frame, len, 0, (void *)&addr,
+			 sizeof(addr)), len, "sendto");
+}
+
+static void send_frame(struct xdp_multi_env *env, int len)
+{
+	send_proto(env, len, TEST_PROTO);
+}
+
+static void sync_rx(struct xdp_multi_env *env)
+{
+	__u64 *marks = &env->skel->bss->marks;
+	__u64 want = READ_ONCE(*marks) + 1;
+
+	send_proto(env, TEST_LEN, MARK_PROTO);
+	ASSERT_TRUE(wait_for(marks, want), "rx synced");
+}
+
+static void expect_run(struct xdp_multi_env *env, int len, int last,
+		       bool pass)
+{
+	__u64 *passed = &env->skel->bss->passed[0];
+	__u64 *hits = &env->skel->bss->hits[last];
+	__u64 want_hits, want_passed;
+
+	want_hits = READ_ONCE(*hits) + 1;
+	want_passed = READ_ONCE(*passed) + 1;
+
+	send_frame(env, len);
+	ASSERT_TRUE(wait_for(hits, want_hits), "last member ran");
+	if (pass) {
+		ASSERT_TRUE(wait_for(passed, want_passed), "passed");
+		return;
+	}
+	sync_rx(env);
+	ASSERT_EQ(READ_ONCE(*passed), want_passed - 1, "not passed");
+}
+
+static void check_query(struct xdp_multi_env *env, __u32 count,
+			const __u32 *ids, bool legacy, __u64 *revision)
+{
+	__u32 prog_ids[8] = {}, prog_flags[8] = {};
+	LIBBPF_OPTS(bpf_prog_query_opts, opts,
+		    .prog_ids = prog_ids,
+		    .prog_attach_flags = prog_flags,
+		    .query_flags = env->mode,
+		    .count = ARRAY_SIZE(prog_ids));
+	__u32 i, flags;
+	int err;
+
+	err = bpf_prog_query_opts(env->ifindex, BPF_XDP_INGRESS, &opts);
+	if (!ASSERT_OK(err, "query"))
+		return;
+	if (!ASSERT_EQ(opts.count, count, "query count"))
+		return;
+	for (i = 0; i < count; i++) {
+		flags = legacy && i + 1 == count ? BPF_XDP_LEGACY_PROG : 0;
+		ASSERT_EQ(prog_ids[i], ids[i], "query prog id");
+		ASSERT_EQ(prog_flags[i], flags, "query prog flags");
+	}
+	if (revision)
+		*revision = opts.revision;
+	if (count < 2)
+		return;
+	memset(prog_ids, 0, sizeof(prog_ids));
+	opts.count = count - 1;
+	ASSERT_EQ(bpf_prog_query_opts(env->ifindex, BPF_XDP_INGRESS, &opts),
+		  -ENOSPC, "query enospc");
+	ASSERT_EQ(opts.count, count, "query required count");
+	ASSERT_EQ(prog_ids[0], ids[0], "query prefix");
+}
+
+static int env_init(struct xdp_multi_env *env, __u32 mode)
+{
+	cpu_set_t cpu;
+	int cpu_id;
+
+	memset(env, 0, sizeof(*env));
+	env->mode = mode;
+	env->sock = -1;
+	if (!ASSERT_OK(sched_getaffinity(0, sizeof(env->cpus), &env->cpus),
+		       "getaffinity"))
+		return -1;
+	cpu_id = sched_getcpu();
+	if (!ASSERT_GE(cpu_id, 0, "getcpu"))
+		return -1;
+	CPU_ZERO(&cpu);
+	CPU_SET(cpu_id, &cpu);
+	if (!ASSERT_OK(sched_setaffinity(0, sizeof(cpu), &cpu), "pin cpu"))
+		return -1;
+	env->pinned = true;
+	env->netns = netns_new("xdp_multi_ns", true);
+	if (!ASSERT_OK_PTR(env->netns, "netns_new"))
+		return -1;
+	SYS(fail, "ip link add xdpm0 address %s type veth peer name xdpm1 address %s",
+	    TX_MAC, RX_MAC);
+	SYS(fail, "ip link set xdpm0 up");
+	SYS(fail, "ip link set xdpm1 up");
+	env->tx_ifindex = if_nametoindex("xdpm0");
+	env->ifindex = if_nametoindex("xdpm1");
+	if (!ASSERT_GT(env->ifindex, 0, "ifindex"))
+		goto fail;
+	env->sock = socket(AF_PACKET, SOCK_RAW | SOCK_CLOEXEC, 0);
+	if (!ASSERT_GE(env->sock, 0, "socket"))
+		goto fail;
+	env->skel = test_xdp_multi__open_and_load();
+	if (!ASSERT_OK_PTR(env->skel, "skel"))
+		goto fail;
+	env->tc_link = bpf_program__attach_tcx(env->skel->progs.tc_count,
+					       env->ifindex, NULL);
+	if (!ASSERT_OK_PTR(env->tc_link, "tc_count"))
+		goto fail;
+	return 0;
+fail:
+	return -1;
+}
+
+static void env_fini(struct xdp_multi_env *env)
+{
+	if (env->sock >= 0)
+		close(env->sock);
+	bpf_link__destroy(env->tc_link);
+	test_xdp_multi__destroy(env->skel);
+	netns_free(env->netns);
+	if (env->pinned)
+		sched_setaffinity(0, sizeof(env->cpus), &env->cpus);
+}
+
+static void test_chain(struct xdp_multi_env *env)
+{
+	struct bpf_link *link_a = NULL, *link_b = NULL, *link_c = NULL;
+	struct test_xdp_multi *skel = env->skel;
+	__u64 revision = 0, cnt;
+	int legacy_fd;
+	int stats_fd;
+	__u32 ids[4];
+
+	legacy_fd = bpf_program__fd(skel->progs.xdp_legacy);
+
+	skel->bss->verdict[0] = XDP_NEXT;
+	skel->bss->verdict[1] = XDP_NEXT;
+	skel->bss->verdict[2] = XDP_NEXT;
+	skel->bss->verdict[3] = XDP_PASS;
+
+	check_query(env, 0, NULL, false, &revision);
+	ASSERT_EQ(revision, 1, "empty revision");
+
+	if (!ASSERT_OK(bpf_xdp_attach(env->ifindex, legacy_fd, env->mode, NULL),
+		       "legacy attach"))
+		return;
+	ids[0] = prog_info(skel->progs.xdp_legacy).id;
+	check_query(env, 1, ids, true, NULL);
+
+	link_a = attach(env, skel->progs.xdp_a, env->ifindex, 0, 0, 0);
+	if (!ASSERT_OK_PTR(link_a, "link a"))
+		goto out;
+	attach_fails(env, skel->progs.xdp_legacy, 0, 0, 0,
+		     "legacy prog as link");
+	ASSERT_EQ(attach_fails(env, skel->progs.xdp_b, 0, 0, 1,
+			       "stale revision"), ESTALE, "stale errno");
+	link_b = attach(env, skel->progs.xdp_b, env->ifindex, 0, 0, 2);
+	if (!ASSERT_OK_PTR(link_b, "link b"))
+		goto out;
+	link_c = attach(env, skel->progs.xdp_c, env->ifindex,
+			BPF_F_BEFORE | BPF_F_LINK, bpf_link__fd(link_a), 0);
+	if (!ASSERT_OK_PTR(link_c, "link c"))
+		goto out;
+
+	ids[0] = prog_info(skel->progs.xdp_c).id;
+	ids[1] = prog_info(skel->progs.xdp_a).id;
+	ids[2] = prog_info(skel->progs.xdp_b).id;
+	ids[3] = prog_info(skel->progs.xdp_legacy).id;
+	check_query(env, 4, ids, true, &revision);
+	ASSERT_EQ(revision, 4, "revision");
+
+	expect_run(env, TEST_LEN, 3, true);
+	ASSERT_EQ(skel->bss->hits[0], skel->bss->hits[3], "a ran");
+	ASSERT_EQ(skel->bss->hits[2], skel->bss->hits[3], "c ran");
+	ASSERT_LT(skel->bss->order[2], skel->bss->order[0], "c before a");
+	ASSERT_LT(skel->bss->order[0], skel->bss->order[1], "a before b");
+	ASSERT_LT(skel->bss->order[1], skel->bss->order[3], "b before legacy");
+
+	skel->bss->verdict[1] = XDP_DROP;
+	expect_run(env, TEST_LEN, 1, false);
+	skel->bss->verdict[1] = XDP_NEXT;
+
+	skel->bss->verdict[3] = XDP_NEXT;
+	expect_run(env, TEST_LEN, 3, false);
+	skel->bss->verdict[3] = XDP_PASS;
+
+	ASSERT_EQ(bpf_link__update_program(link_c, skel->progs.xdp_b), -EEXIST,
+		  "update to existing member");
+
+	stats_fd = bpf_enable_stats(BPF_STATS_RUN_TIME);
+	if (ASSERT_GE(stats_fd, 0, "enable stats")) {
+		cnt = prog_info(skel->progs.xdp_a).run_cnt;
+		expect_run(env, TEST_LEN, 3, true);
+		ASSERT_GT(prog_info(skel->progs.xdp_a).run_cnt, cnt,
+			  "member stats");
+		close(stats_fd);
+	}
+
+	bpf_link__destroy(link_c);
+	bpf_link__destroy(link_a);
+	bpf_link__destroy(link_b);
+	link_a = link_b = link_c = NULL;
+	ids[0] = prog_info(skel->progs.xdp_legacy).id;
+	check_query(env, 1, ids, true, NULL);
+	expect_run(env, TEST_LEN, 3, true);
+
+	ASSERT_OK(bpf_xdp_detach(env->ifindex, env->mode, NULL),
+		  "legacy detach");
+	check_query(env, 0, NULL, false, &revision);
+	ASSERT_EQ(revision, 1, "revision restarts");
+
+	link_a = attach(env, skel->progs.xdp_a, env->ifindex, 0, 0, 0);
+	if (!ASSERT_OK_PTR(link_a, "link a alone"))
+		goto out;
+	expect_run(env, TEST_LEN, 0, true);
+out:
+	bpf_link__destroy(link_c);
+	bpf_link__destroy(link_b);
+	bpf_link__destroy(link_a);
+	bpf_xdp_detach(env->ifindex, env->mode, NULL);
+}
+
+static void test_redirect(struct xdp_multi_env *env)
+{
+	struct bpf_link *first = NULL, *last = NULL, *tc = NULL;
+	__u64 *next_hits = &env->skel->bss->next_hits;
+	struct test_xdp_multi *skel = env->skel;
+	__u64 *passed = &skel->bss->passed[0];
+	__u64 *out = &skel->bss->passed[1];
+	__u64 *hits = &skel->bss->hits[1];
+	__u64 before, delivered, ran;
+	int out_ifindex;
+	__u64 next_ran;
+
+	SYS(fail, "ip link add xp0 type veth peer name xp1");
+	SYS(fail, "ip link set xp0 up");
+	SYS(fail, "ip link set xp1 up");
+	out_ifindex = if_nametoindex("xp1");
+	skel->bss->out_ifindex = out_ifindex;
+	skel->bss->redirect_ifindex = if_nametoindex("xp0");
+	skel->bss->verdict[1] = XDP_REDIRECT;
+	skel->bss->verdict[2] = XDP_PASS;
+	tc = bpf_program__attach_tcx(skel->progs.tc_count, out_ifindex, NULL);
+	if (!ASSERT_OK_PTR(tc, "tc_count out"))
+		goto fail;
+	if (env->mode == XDP_FLAGS_DRV_MODE &&
+	    !ASSERT_OK(bpf_xdp_attach(out_ifindex,
+				      bpf_program__fd(skel->progs.xdp_c),
+				      env->mode, NULL), "peer xdp"))
+		goto fail;
+
+	first = attach(env, skel->progs.xdp_redirect_next, env->ifindex, 0, 0,
+		       0);
+	last = attach(env, skel->progs.xdp_b, env->ifindex, 0, 0, 0);
+	if (!ASSERT_OK_PTR(first, "first") || !ASSERT_OK_PTR(last, "last"))
+		goto out;
+
+	before = READ_ONCE(*out);
+	delivered = READ_ONCE(*passed);
+	next_ran = READ_ONCE(*next_hits);
+	ran = READ_ONCE(*hits);
+	send_frame(env, TEST_LEN);
+	ASSERT_TRUE(wait_for(next_hits, next_ran + 1), "first member ran");
+	ASSERT_TRUE(wait_for(hits, ran + 1), "last member ran");
+	sync_rx(env);
+	ASSERT_EQ(READ_ONCE(*passed), delivered, "not delivered");
+
+	if (!ASSERT_OK(bpf_link__update_program(last, skel->progs.xdp_redirect),
+		       "update last"))
+		goto out;
+	send_frame(env, TEST_LEN);
+	ASSERT_TRUE(wait_for(out, before + 1), "redirected");
+	sync_rx(env);
+	ASSERT_EQ(READ_ONCE(*out), before + 1, "stale redirect discarded");
+out:
+	bpf_link__destroy(first);
+	bpf_link__destroy(last);
+fail:
+	bpf_link__destroy(tc);
+	SYS_NOFAIL("ip link del xp0");
+}
+
+static void test_frags(struct xdp_multi_env *env)
+{
+	int mtu = min(2 * getpagesize(), (int)ETH_MAX_MTU);
+	struct bpf_link *first = NULL, *last = NULL;
+	struct test_xdp_multi *skel = env->skel;
+
+	SYS(out, "ip link set xdpm0 mtu %d", mtu);
+	SYS(out, "ip link set xdpm1 mtu %d", mtu);
+	skel->bss->verdict[0] = XDP_NEXT;
+	skel->bss->verdict[1] = XDP_PASS;
+
+	attach_fails(env, skel->progs.xdp_a, 0, 0, 0,
+		     "linear member on jumbo mtu");
+	first = attach(env, skel->progs.xdp_frags_a, env->ifindex, 0, 0, 0);
+	if (!ASSERT_OK_PTR(first, "frags member"))
+		goto out;
+	attach_fails(env, skel->progs.xdp_a, 0, 0, 0, "mismatched member");
+	ASSERT_EQ(bpf_link__update_program(first, skel->progs.xdp_a), -EINVAL,
+		  "mismatched update");
+	ASSERT_EQ(bpf_xdp_attach(env->ifindex,
+				 bpf_program__fd(skel->progs.xdp_legacy),
+				 env->mode, NULL), -EINVAL,
+		  "mismatched legacy");
+	last = attach(env, skel->progs.xdp_frags_b, env->ifindex, 0, 0, 0);
+	if (!ASSERT_OK_PTR(last, "second frags member"))
+		goto out;
+	expect_run(env, mtu, 1, true);
+	ASSERT_EQ(skel->bss->frags_len, mtu, "frags len");
+	ASSERT_EQ(skel->bss->frags_last, (__u8)(mtu - 1), "frags last byte");
+out:
+	bpf_link__destroy(first);
+	bpf_link__destroy(last);
+	SYS_NOFAIL("ip link set xdpm1 mtu 1500");
+	SYS_NOFAIL("ip link set xdpm0 mtu 1500");
+}
+
+static void test_unregister(struct xdp_multi_env *env)
+{
+	struct test_xdp_multi *skel = env->skel;
+	struct bpf_link_info info = {};
+	__u32 len = sizeof(info);
+	struct bpf_link *link;
+	int fd;
+
+	if (!ASSERT_OK(bpf_xdp_attach(env->ifindex,
+				      bpf_program__fd(skel->progs.xdp_legacy),
+				      env->mode, NULL), "legacy attach"))
+		return;
+	link = attach(env, skel->progs.xdp_a, env->ifindex, 0, 0, 0);
+	if (!ASSERT_OK_PTR(link, "link"))
+		return;
+	fd = bpf_link__fd(link);
+	if (ASSERT_OK(bpf_link_get_info_by_fd(fd, &info, &len), "info")) {
+		ASSERT_EQ(info.xdp.attach_type, BPF_XDP_INGRESS, "attach type");
+		ASSERT_EQ(info.xdp.ifindex, env->ifindex, "ifindex");
+		ASSERT_EQ(info.xdp.mode, env->mode, "mode");
+	}
+	SYS(out, "ip link del xdpm1");
+	memset(&info, 0, sizeof(info));
+	if (ASSERT_OK(bpf_link_get_info_by_fd(fd, &info, &len), "info gone")) {
+		ASSERT_EQ(info.xdp.ifindex, 0, "ifindex gone");
+		ASSERT_EQ(info.xdp.mode, 0, "mode gone");
+	}
+	ASSERT_EQ(bpf_link__update_program(link, skel->progs.xdp_b), -ENOLINK,
+		  "update after unregister");
+out:
+	bpf_link__destroy(link);
+}
+
+void test_xdp_multi(void)
+{
+	static const __u32 modes[] = { XDP_FLAGS_SKB_MODE, XDP_FLAGS_DRV_MODE };
+	static const char * const names[] = { "generic", "native" };
+	struct xdp_multi_env env;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(modes); i++) {
+		if (!test__start_subtest(names[i]))
+			continue;
+		if (!env_init(&env, modes[i])) {
+			test_chain(&env);
+			test_redirect(&env);
+			if (modes[i] == XDP_FLAGS_DRV_MODE)
+				test_frags(&env);
+			test_unregister(&env);
+		}
+		env_fini(&env);
+	}
+}
diff --git a/tools/testing/selftests/bpf/progs/test_xdp_multi.c b/tools/testing/selftests/bpf/progs/test_xdp_multi.c
new file mode 100644
index 000000000000..f00a1ed124b9
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_xdp_multi.c
@@ -0,0 +1,113 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/bpf.h>
+#include <linux/if_ether.h>
+#include <linux/pkt_cls.h>
+#include <bpf/bpf_endian.h>
+#include <bpf/bpf_helpers.h>
+
+#define TEST_PROTO 0x88b5
+#define MARK_PROTO 0x88b6
+
+__u32 verdict[4];
+__u64 hits[4];
+__u32 order[4];
+__u32 seq;
+__u64 passed[2];
+__u64 marks;
+__u64 next_hits;
+__u32 frags_len;
+__u8 frags_last;
+__u32 redirect_ifindex;
+__u32 out_ifindex;
+
+static __always_inline int is_test(struct xdp_md *ctx)
+{
+	void *data_end = (void *)(long)ctx->data_end;
+	struct ethhdr *eth = (void *)(long)ctx->data;
+
+	return (void *)(eth + 1) <= data_end &&
+	       eth->h_proto == bpf_htons(TEST_PROTO);
+}
+
+static __always_inline int run(struct xdp_md *ctx, int idx)
+{
+	__u32 ret;
+
+	if (!is_test(ctx))
+		return XDP_PASS;
+	ret = verdict[idx];
+	order[idx] = ++seq;
+	__sync_fetch_and_add(&hits[idx], 1);
+	return ret;
+}
+
+SEC("xdp")
+int xdp_a(struct xdp_md *ctx)
+{
+	return run(ctx, 0);
+}
+
+SEC("xdp")
+int xdp_b(struct xdp_md *ctx)
+{
+	return run(ctx, 1);
+}
+
+SEC("xdp")
+int xdp_c(struct xdp_md *ctx)
+{
+	return run(ctx, 2);
+}
+
+SEC("xdp")
+int xdp_legacy(struct xdp_md *ctx)
+{
+	return run(ctx, 3);
+}
+
+SEC("xdp.frags")
+int xdp_frags_a(struct xdp_md *ctx)
+{
+	return run(ctx, 0);
+}
+
+SEC("xdp.frags")
+int xdp_frags_b(struct xdp_md *ctx)
+{
+	__u32 len = bpf_xdp_get_buff_len(ctx);
+	__u8 last = 0;
+
+	if (is_test(ctx) && len &&
+	    !bpf_xdp_load_bytes(ctx, len - 1, &last, 1)) {
+		frags_len = len;
+		frags_last = last;
+	}
+	return run(ctx, 1);
+}
+
+SEC("xdp")
+int xdp_redirect(struct xdp_md *ctx)
+{
+	return bpf_redirect(redirect_ifindex, 0);
+}
+
+SEC("xdp")
+int xdp_redirect_next(struct xdp_md *ctx)
+{
+	if (is_test(ctx))
+		__sync_fetch_and_add(&next_hits, 1);
+	bpf_redirect(redirect_ifindex, 0);
+	return XDP_NEXT;
+}
+
+SEC("tcx/ingress")
+int tc_count(struct __sk_buff *skb)
+{
+	if (skb->protocol == bpf_htons(TEST_PROTO))
+		__sync_fetch_and_add(&passed[skb->ifindex == out_ifindex], 1);
+	else if (skb->protocol == bpf_htons(MARK_PROTO))
+		__sync_fetch_and_add(&marks, 1);
+	return TCX_PASS;
+}
+
+char _license[] SEC("license") = "GPL";
-- 
2.47.3

