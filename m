Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514882;
	b=BYgWVV4tqie1WY8JNZSp4KH3NVFZR4t+KvrVKvn8BiFIkVkM0XuRIlJmoLaNqZLypVTb
	 6ZwCRHeTlET6lfOcVpZNbOK/3e8+b1pkorUg+lj1mom0FXL5lP5L/DRbgeo0asover8Rq
	 rNxWFFWTs8fmRxXjee6TMH7/ViyLgtdiqqPLUKJJEdsCanLBalYWElamY5RqIBzFhVYWo
	 uTLTkT6VpUnlZYpnR79tS+u+1qdZS2oYZBmrOolqzL1Zib9s/0izYttOsA15QbkkhNAt3
	 qFL8LNc7nZuBkf8gb2THauooeabNtMEPpCUxiig2mpJUPmOQ2u0pF7mAvFWGM4H/lOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XoPeSjpP3vS8evD6AvQ2XvxL4XAFoqtOMLrwE1mJm2o=;
	b=FeDcRzZ+FWBimw5SB0b7a9H0H3Z7bqEJG6nRF2lob1y4mvcQpI77DquWYbabdgBEJ5r9
	 eqk1wxFgecBkyB8SSDjU6y4Gxh3X4izbty1q42bRaWfSsztgP1CMuDl8xFxJ2KPVomSzI
	 +CIG4GBeWIO8hp2iJCrFmG0GoUqin9C4lwTYj4FacnCTuMcGnsOcQluXMvQ5bbGhy61wC
	 Tce3O5sAKWURTfMd2cipnkiloSV7o5kFTYG9DiwRAp3llZTErbTYETmnrlFpQTAflOa0f
	 MWodp5L52D8dGHiNaJxFfQxmgRcB8J0ZdpLEMSWy9SPSy2dtdxbuKiPbun02m8GotoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=bqH83+B6;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C9160A2613
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 13:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46C9160A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=bqH83+B6
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ec2361c706so426113f8f.3
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 05:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797514880; x=1798119680; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XoPeSjpP3vS8evD6AvQ2XvxL4XAFoqtOMLrwE1mJm2o=;
        b=bqH83+B6Q+Er1QvNrU3m3Bbvyw+CeXTxpqo+BdCXfOnEtEubCDhPAd585UGrI7mpV+
         vQgAPxPDMdYhNKC2SraEJY0ssufIK/iqkb5jUmQhJBvnNYuQ8SlK4hdz55JSYnPFp/t3
         DFuujMAc8nB/bbCzn3NeLNB9VMYeUSzTryBijYFR7ZX6aQfYs//65aCHFAKdnrRDl0Ag
         LkTy0biGwCtLim4NA9ioUVI7z5U1CQHiICDieBxNkm8dFTz7dcd2K8jxFyBn343tvd6H
         5VNC0DriRGFC3VDzs+KbosNsCxNWqoLCBDhU3gJIYxS1vMl3e9qsB6Zhes6dpEDPCXME
         iKdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514880; x=1798119680;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XoPeSjpP3vS8evD6AvQ2XvxL4XAFoqtOMLrwE1mJm2o=;
        b=1jgauKGIVhhCWowYE6x+M6EwH0mKzS+SgyY1DqVntG/QYazAHKTNwPHbx535FQkpuH
         5D1y1+YQyfphy6AVw3mOnSAmVQCcGQBvKdR5qOYueWQwcnu5h5cg8hYA1hfstrDXn8/l
         GEx9XowuVrSY8UsOhDaBg3qHPOfnV6guLgQwgtDiGBbjGrn7VEwVe8YqEK0Iixe5kS/L
         m/6V5l2UycGNEXsD02w5YV2xCKIr82RoPqaG/iikNaYZLw7z3fCx7eCkRJvNlsSFsiSN
         TJ3AQ2IiCrw5rEP/Bw5/fI+ssWyrSo2TPzLNwNdgPCbwmNKx+k54fPsQ3Wc+0vgmhjoE
         wEng==
X-Gm-Message-State: AB4q+uFT5KMi1oWZme4Yjjf6bnaIgfinCE1LXsk7vtDkPKpcyBHkG1ri
	1fA+/1wcWp56ZxAwAY2UPk8svs7Yf47lNTRjft/FhMMFYp5kZ9oTpc84IxSqAVPz0qpSB9xra24
	NFTW6
X-Gm-Gg: AZFdTZeXiA62U3OUOx/Hm9WtDpxq4JWKY7yZXoGMyPz+YZ8iz8Eb4bl3FZH6+bigxg3
	KfTPMMUBq5FXSSDYUmVCwMp+3mUNyhVL4UVtmP4qT8jspzwUkDanuFUTP8pOdvVyulCFjr84dRt
	t2MfR26ft07Il4p0zEFwxA/w4cJufyucrdzGlZVSeJlpFsPIdJIwihc5Epz+yc42SZiA97lHvvJ
	pqZNBEf5v1UGj9JnExQ0mZispbgzkbXO+BrKs4XcExF+r8YlEDMXRgsp3tvyS2KmynGmofmUn70
	+aat7Kr6PKDFV6eFVhOYbnwhxTkrCOgC1pj26ztW/VepmsMByUB2300yIRmpxLKcaPHPDz+LFnw
	APEt6nHnO+j8MtbdiIPaAfRBFfUd3kbmb7898r1/eMVtQus7y52YqUGJLaCmcAET1aIPqbT6B0K
	rPyhbCtdqGrQirulll7nJombfkFOOD8UfVsAKJUbgbtrDq4kZ1zUQEb7QEqGJ+NCmMqT/jNPTtA
	FObadetCt8ub/sxLRfM+ybqpt1y1NtRegDT2ZDgej6p+A4AaSCrBXdKZA6wgx/QQPKT48lRqkDb
	EBtB51PP+uqG8oiIa1QwCqg79yOLVRfsd9GkwV7/DGu+kxIJtOP7jSfgCbvbrYDM5efMeZRM
X-Received: by 2002:a05:6000:2c05:b0:48f:bf71:2ad9 with SMTP id ffacd0b85a97d-4ec1d6a63damr3992316f8f.41.1797514879601;
        Thu, 17 Dec 2026 05:41:19 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm12870452f8f.58.2026.12.17.05.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:41:19 -0800 (PST)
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
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next v3 11/12] selftests/bpf: test XDP multi attachments
Date: Thu, 17 Dec 2026 15:41:01 +0200
Message-ID: <20261217134102.1002987-12-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217134102.1002987-1-razor@blackwall.org>
References: <20261217134102.1002987-1-razor@blackwall.org>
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
link update, query output and bounds, per-member statistics, redirects
and XDP_NEXT as the bpf_redirect_map() lookup failure action, fragment
length and last byte, chain teardown and device unregister.

Members record their position in the chain and count the frames they
see. Checks that a frame was not delivered send a marker frame of
another ethertype afterwards and wait for it at TC ingress. Members
return XDP_PASS for the marker, except in the redirect check, where it
is redirected after the test frame and counted at the TC ingress of the
redirect target's veth peer. The test pins itself to one CPU, so in
generic mode both frames go through the same backlog queue and the
marker arrives only after the earlier frame was processed. Native veth
XDP uses a single receive ring and keeps the order as well. IPv6 is
disabled on the veth devices the test creates, so the test is the only
sender and XDP always runs on its CPU. The jumbo MTU is derived from the
page size and exceeds the linear limit of veth on pages of up to 64 KiB.
On larger pages the maximum MTU fits in the linear area, so the fragment
test, a native subtest of its own, is skipped there.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
v2:
 - Check that the chain is gone once only the legacy program remains,
   which the reinstall of the legacy program on the last detach
   provides (sashiko)
 - Disable IPv6 on the test's veth devices and fail if that does not
   work. DAD and MLD packets could leave the veth NAPI scheduled on
   another CPU, where the relaxed counter updates are not ordered
   against the test's reads (sashiko)
 - Test XDP_NEXT as the bpf_redirect_map() lookup failure action
   instead of a discarded redirect, and expect only multi links in the
   query (Alexei)
 - Compare every ID returned by the bounded query, check that a
   redirected frame is not also delivered at the original ingress,
   and move the fragment test into its own native_frags subtest,
   skipped with a message on pages larger than 64 KiB, where the
   maximum MTU fits in the linear area of veth (sashiko)
 - Check the errno of every refused attach (sashiko)

Notes to Sashiko:
 - env_init() fails instead of skipping without network namespaces
   or veth. Every per-architecture BPF selftest config sets
   CONFIG_VETH=y, and other prog_tests create namespaces and veths the
   same way.
 - The CPU pinning uses a fixed size cpu_set_t, which limits the test
   to hosts with at most CPU_SETSIZE CPUs. Same as the other BPF
   selftests that pin themselves (percpu_alloc, wq, exe_ctx).
 - env_init() fails when IPv6 cannot be disabled, as on a kernel without
   IPv6. Required by the BPF selftest config (CONFIG_IPV6=y);
   lwt_redirect also disables IPv6 with SYS(), through
   net.ipv6.conf.all.
---
 .../selftests/bpf/prog_tests/xdp_multi.c      | 476 ++++++++++++++++++
 .../selftests/bpf/progs/test_xdp_multi.c      | 119 +++++
 2 files changed, 595 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/xdp_multi.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_xdp_multi.c

diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_multi.c b/tools/testing/selftests/bpf/prog_tests/xdp_multi.c
new file mode 100644
index 000000000000..ed01cde172ca
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/xdp_multi.c
@@ -0,0 +1,476 @@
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
+			const __u32 *ids, __u64 *revision)
+{
+	__u32 prog_ids[8] = {};
+	LIBBPF_OPTS(bpf_prog_query_opts, opts,
+		    .prog_ids = prog_ids,
+		    .count = ARRAY_SIZE(prog_ids));
+	int err;
+	__u32 i;
+
+	err = bpf_prog_query_opts(env->ifindex, BPF_XDP_INGRESS, &opts);
+	if (!ASSERT_OK(err, "query"))
+		return;
+	if (!ASSERT_EQ(opts.count, count, "query count"))
+		return;
+	for (i = 0; i < count; i++)
+		ASSERT_EQ(prog_ids[i], ids[i], "query prog id");
+	if (revision)
+		*revision = opts.revision;
+	if (count < 2)
+		return;
+	memset(prog_ids, 0, sizeof(prog_ids));
+	opts.count = count - 1;
+	ASSERT_EQ(bpf_prog_query_opts(env->ifindex, BPF_XDP_INGRESS, &opts),
+		  -ENOSPC, "query enospc");
+	ASSERT_EQ(opts.count, count, "query required count");
+	for (i = 0; i < count - 1; i++)
+		ASSERT_EQ(prog_ids[i], ids[i], "query prefix");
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
+	SYS(fail, "sysctl -qw net.ipv6.conf.default.disable_ipv6=1");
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
+	__u32 ids[3];
+
+	legacy_fd = bpf_program__fd(skel->progs.xdp_legacy);
+
+	skel->bss->verdict[0] = XDP_NEXT;
+	skel->bss->verdict[1] = XDP_NEXT;
+	skel->bss->verdict[2] = XDP_NEXT;
+	skel->bss->verdict[3] = XDP_PASS;
+
+	check_query(env, 0, NULL, &revision);
+	ASSERT_EQ(revision, 1, "empty revision");
+
+	if (!ASSERT_OK(bpf_xdp_attach(env->ifindex, legacy_fd, env->mode, NULL),
+		       "legacy attach"))
+		return;
+	check_query(env, 0, NULL, NULL);
+
+	link_a = attach(env, skel->progs.xdp_a, env->ifindex, 0, 0, 0);
+	if (!ASSERT_OK_PTR(link_a, "link a"))
+		goto out;
+	ASSERT_EQ(attach_fails(env, skel->progs.xdp_legacy, 0, 0, 0,
+			       "legacy prog as link"), EEXIST, "legacy errno");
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
+	check_query(env, 3, ids, &revision);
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
+	check_query(env, 0, NULL, &revision);
+	ASSERT_EQ(revision, 1, "legacy reinstalled");
+	expect_run(env, TEST_LEN, 3, true);
+
+	ASSERT_OK(bpf_xdp_detach(env->ifindex, env->mode, NULL),
+		  "legacy detach");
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
+	skel->bss->verdict[1] = XDP_PASS;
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
+	ASSERT_TRUE(wait_for(hits, ran + 1), "lookup failure continues");
+	ASSERT_TRUE(wait_for(passed, delivered + 1), "delivered");
+
+	if (!ASSERT_OK(bpf_link__update_program(last, skel->progs.xdp_redirect),
+		       "update last"))
+		goto out;
+	send_frame(env, TEST_LEN);
+	ASSERT_TRUE(wait_for(out, before + 1), "redirected");
+	sync_rx(env);
+	ASSERT_EQ(READ_ONCE(*passed), delivered + 1, "not delivered at ingress");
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
+	if (getpagesize() > 64 * 1024) {
+		printf("%s:SKIP:page size %d keeps the maximum MTU linear\n",
+		       __func__, getpagesize());
+		test__skip();
+		return;
+	}
+	SYS(out, "ip link set xdpm0 mtu %d", mtu);
+	SYS(out, "ip link set xdpm1 mtu %d", mtu);
+	skel->bss->verdict[0] = XDP_NEXT;
+	skel->bss->verdict[1] = XDP_PASS;
+
+	ASSERT_EQ(attach_fails(env, skel->progs.xdp_a, 0, 0, 0,
+			       "linear member on jumbo mtu"), ERANGE,
+		  "linear errno");
+	first = attach(env, skel->progs.xdp_frags_a, env->ifindex, 0, 0, 0);
+	if (!ASSERT_OK_PTR(first, "frags member"))
+		goto out;
+	ASSERT_EQ(attach_fails(env, skel->progs.xdp_a, 0, 0, 0,
+			       "mismatched member"), EINVAL, "mismatched errno");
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
+			test_unregister(&env);
+		}
+		env_fini(&env);
+	}
+	if (test__start_subtest("native_frags")) {
+		if (!env_init(&env, XDP_FLAGS_DRV_MODE))
+			test_frags(&env);
+		env_fini(&env);
+	}
+}
diff --git a/tools/testing/selftests/bpf/progs/test_xdp_multi.c b/tools/testing/selftests/bpf/progs/test_xdp_multi.c
new file mode 100644
index 000000000000..b0128daa8eb8
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_xdp_multi.c
@@ -0,0 +1,119 @@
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
+struct {
+	__uint(type, BPF_MAP_TYPE_DEVMAP);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__type(value, __u32);
+} empty_devmap SEC(".maps");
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
+	return bpf_redirect_map(&empty_devmap, 0, XDP_NEXT);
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

