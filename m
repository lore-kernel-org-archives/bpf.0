Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.74.67.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537304;
	b=ShqCse7zrx4kz7+ofCZmn2mr0ARuzCgBFd/6ku6jtyukN/NPT7e3nZaCW9rzUb/RkulL
	 zBqdlpyGsv55vKSpZRliwsaSzffSCWMcsx6Gn4JN5sPmijGdIKTLGzt3E9SOyHZDq029w
	 QAuPne/ipdhX/S6sGU6RDUakDUEDy0sWfm8ZzjVN/NWTCl2We7no2KdjRmt7st30MD0yO
	 UjlerdD+J+Pt+M6Xhgoh69yyxEx27EpUxDUtHSB/aE4+Rv/XUbGnlLC1g0H62ta+t9HK8
	 ja4jt/mx+LRNxNSPex9IQv8N/6pLGAizsPtjsXJpOc1oertxKFI3qfSxVANXzNujejg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537304;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 DKIM-Signature;
	bh=xDqCu5929iuTeMPMaCziw3cWs+ikgs4dsbXYzhB9tUU=;
	b=zoIh/uIRsbI7Zo0i+sojdzu2bcq245oJdUsW7s8AIFCtzUO6s6wrIqua8Hg33BotBHAs
	 o9Av1Gd+Z2iC5zYF14Z1Y98OUPaKWRUU17maXBi6GCyLMdr9pbeWzHla/xxiH4caYsrpV
	 d6f17z2OLN2sYxR4MA1oSAA90r54s7MS1ExVigZWC8pb8ULIG7zAiae9x/IMwCGyW/5zT
	 HipJbLIygKoeCD3nv0lAMHxAn9UtqhpHV5zlRYF37WiiLs3YkEWQ8BtI3khJ2Su2ldKYR
	 KGTS/iaeipW/QWdXn5WiiCqlFMPxDY9dNL0RlQQwT1IE8erdGiF8IbksX0IHnGuAj+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=poczta.fm;
	spf=pass smtp.mailfrom=poczta.fm;
	dkim=pass header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=ObGH1kig;
	arc=none smtp.remote-ip=217.74.67.49
Received: from smtpo49.interia.pl (smtpo49.interia.pl [217.74.67.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C230606A686
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 09:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C230606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=poczta.fm
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=poczta.fm
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=ObGH1kig
Received: from localhost (unknown [80.68.231.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by poczta.interia.pl (INTERIA.PL) with ESMTPSA;
	Tue, 29 Dec 2026 10:41:39 +0100 (CET)
From: Slawomir Stepien <sst@poczta.fm>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>
Cc: bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Dudu Lu <phx0fer@gmail.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Matt Fleming <mfleming@cloudflare.com>,
	Octavian Purdila <tavip@google.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Slawomir Stepien <sst@poczta.fm>
Subject: [PATCH net v11 5/6] selftests/bpf: add xdp_shrink_frags
Date: Tue, 29 Dec 2026 10:41:16 +0100
Message-ID: <20261229094117.425334-6-sst@poczta.fm>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229094117.425334-1-sst@poczta.fm>
References: <20261229094117.425334-1-sst@poczta.fm>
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=poczta.fm; s=dk;
	t=1798537301; bh=xDqCu5929iuTeMPMaCziw3cWs+ikgs4dsbXYzhB9tUU=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=ObGH1kignMPHT0ubZxvETfo71UN+YEcuUWZD8UnAunK/gdbAHGV93Rz45y5qhpTnf
	 BhJHbQTlvpICqZxQhDTMhclwH5RZKoXcEMzPVl/0powS4iPyEyqdxWrpGbtFQtkjcj
	 /6eg3wMrJ3XoWueiRGrlbeEBrhYmiWRt3rM7cUD0=

From: Jiayuan Chen <jiayuan.chen@linux.dev>

Add a test that attaches an xdp.frags program which shrinks a whole frag
away, so xdp_buff_shrink_data() frees a page_pool frag.

test_tun triggers the page-type mismatch on the generic XDP path.
test_veth triggers the same mismatch on the veth path.
test_veth_tx bounces the cow'd buff with XDP_TX so the peer runs a frags
program on the resulting frame, covering the buff -> frame -> buff path.

Without the fixes for generic XDP and for veth skbs, test_tun and
test_veth make bad_page() report "Bad page state ... page_pool leak" and
set TAINT_BAD_PAGE, which fails them. test_veth_tx passes there too: it
checks that the page_pool mem type of the buff does not reach the frame,
which would make page_pool WARN about a plain page, so the test checks
TAINT_WARN as well. A subtest also fails when the program shrank no buff
with frags.

The bits are global, so the test runs serially. They stay set until
reboot, so a subtest that starts with one of them set skips: in a full
run without the fixes, test_tun fails and the other subtests skip.
bad_page() only checks freed pages when page checks are on
(CONFIG_DEBUG_VM, check_pages=1, or a page debugging or hardening option
such as init_on_alloc=1); without them, test_tun and test_veth pass
there too.

The packet sizes only leave a frag after the cow on 4K pages, so the
subtests skip elsewhere.

Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
[sst: reworded the comments for the on-stack rxq info and the copy
 conditions, added the TAINT_BAD_PAGE and TAINT_WARN checks, which make
 the test serial, and the count of shrunk buffs with frags, and said which
 subtests fail without the fixes]
Signed-off-by: Slawomir Stepien <sst@poczta.fm>
---
 .../bpf/prog_tests/xdp_shrink_frags.c         | 379 ++++++++++++++++++
 .../selftests/bpf/progs/xdp_shrink_frags.c    |  42 ++
 2 files changed, 421 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/xdp_shrink_frags.c
 create mode 100644 tools/testing/selftests/bpf/progs/xdp_shrink_frags.c

diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_shrink_frags.c b/tools/testing/selftests/bpf/prog_tests/xdp_shrink_frags.c
new file mode 100644
index 000000000000..89802e77559c
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/xdp_shrink_frags.c
@@ -0,0 +1,379 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <test_progs.h>
+#include <network_helpers.h>
+#include <linux/if_tun.h>
+#include <linux/if_ether.h>
+#include <sys/uio.h>
+#include <net/if.h>
+#include <arpa/inet.h>
+#include "xdp_shrink_frags.skel.h"
+
+/*
+ * An XDP program that shrinks into the frags frees a page_pool frag.
+ * skb-backed XDP copies the skb into page_pool memory when it cannot run on
+ * it as it is (skb_cow_data_for_xdp() for generic XDP, skb_pp_cow_data() for
+ * veth), but the shared rxq is registered as MEM_TYPE_PAGE_SHARED, so a buggy
+ * kernel frees the frag with page_frag_free() -> "Bad page state ...
+ * page_pool leak".
+ */
+
+#define TAP_NAME	"xdp_shrink0"
+#define TAP_NETNS	"xdp_shrink_tap"
+
+#define NS_NAME_MAX_LEN	32
+#define VETH_LOCAL	"xdp_shrinkA"
+#define VETH_PEER	"xdp_shrinkB"
+#define VETH_LOCAL_IP	"10.9.9.1"
+#define VETH_PEER_IP	"10.9.9.2"
+#define VETH_LOCAL_MAC	"02:00:00:00:00:01"
+
+/*
+ * skb_pp_cow_data() keeps up to one page in the linear part, so the packet
+ * sizes below only leave a frag (smaller than the 3000-byte shrink, so it is
+ * released as a whole) on 4K pages. Skip elsewhere rather than run a test
+ * that cannot tell a fixed kernel from a buggy one.
+ */
+#define PAGE_SIZE_4K	4096
+
+/*
+ * Generous, so a loaded CI does not fail the assert prematurely; normally
+ * the first check already succeeds.
+ */
+#define WAIT_ITERS	10000
+#define WAIT_US		1000
+
+/* bits 5 and 9 of /proc/sys/kernel/tainted */
+#define TAINT_BAD_PAGE		(1UL << 5)
+#define TAINT_WARN		(1UL << 9)
+#define TAINT_CHECKED		(TAINT_BAD_PAGE | TAINT_WARN)
+
+static void wait_for_prog(struct xdp_shrink_frags *skel)
+{
+	int i;
+
+	for (i = 0; i < WAIT_ITERS && !skel->bss->frags_shrunk; i++)
+		usleep(WAIT_US);
+}
+
+static int read_taint(unsigned long *taint)
+{
+	FILE *f;
+	int n;
+
+	f = fopen("/proc/sys/kernel/tainted", "r");
+	if (!f)
+		return -errno;
+	n = fscanf(f, "%lu", taint);
+	fclose(f);
+
+	return n == 1 ? 0 : -EINVAL;
+}
+
+/*
+ * A page freed the wrong way fails nothing the test can see, but the kernel
+ * reports it. A page_pool page freed as a plain page hits bad_page(), which
+ * prints "Bad page state ... page_pool leak" and sets TAINT_BAD_PAGE. A plain
+ * page returned to a page_pool drops a pp_ref_count reference nobody took,
+ * which page_pool WARNs about, setting TAINT_WARN. So check both bits around
+ * each subtest. They are global, so the test runs serially, and they stay set
+ * until reboot, so a subtest that starts with one of them set cannot tell and
+ * skips. bad_page() only checks freed pages when page checks are on
+ * (CONFIG_DEBUG_VM, check_pages=1, or a page debugging or hardening option
+ * such as init_on_alloc=1), so without them the first case passes.
+ */
+static void run_subtest(void (*fn)(struct xdp_shrink_frags *skel),
+			struct xdp_shrink_frags *skel)
+{
+	unsigned long before, after;
+
+	if (getpagesize() != PAGE_SIZE_4K) {
+		printf("%s:SKIP: the packets only leave a frag on 4K pages\n",
+		       __func__);
+		test__skip();
+		return;
+	}
+
+	if (read_taint(&before)) {
+		printf("%s:SKIP: cannot read /proc/sys/kernel/tainted\n",
+		       __func__);
+		test__skip();
+		return;
+	}
+
+	skel->bss->frags_shrunk = 0;
+
+	fn(skel);
+
+	if (before & TAINT_CHECKED) {
+		printf("%s:SKIP: TAINT_BAD_PAGE or TAINT_WARN was set already\n",
+		       __func__);
+		test__skip();
+		return;
+	}
+
+	if (!ASSERT_OK(read_taint(&after), "read_taint"))
+		return;
+	ASSERT_FALSE(after & TAINT_BAD_PAGE, "TAINT_BAD_PAGE");
+	ASSERT_FALSE(after & TAINT_WARN, "TAINT_WARN");
+}
+
+static int create_tap_napi_frags(const char *ifname)
+{
+	struct ifreq ifr = {
+		.ifr_flags = IFF_TAP | IFF_NO_PI | IFF_NAPI | IFF_NAPI_FRAGS,
+	};
+	int fd, err;
+
+	strscpy(ifr.ifr_name, ifname);
+
+	fd = open("/dev/net/tun", O_RDWR);
+	if (fd < 0)
+		return -errno;
+
+	err = ioctl(fd, TUNSETIFF, &ifr);
+	if (err) {
+		err = -errno;
+		close(fd);
+		return err;
+	}
+
+	return fd;
+}
+
+/*
+ * Similar to flow_dissector.c: writev() an IFF_NAPI_FRAGS tap to build a
+ * nonlinear skb that tun runs through do_xdp_generic().
+ */
+static void test_tun(struct xdp_shrink_frags *skel)
+{
+	__u8 head[74], frag1[2048], frag2[2048];
+	struct ethhdr *eth = (void *)head;
+	int tap_fd = -1, ifindex, err;
+	struct netns_obj *ns = NULL;
+	struct iovec iov[3];
+	ssize_t n;
+
+	ns = netns_new(TAP_NETNS, true);
+	if (!ASSERT_OK_PTR(ns, "netns_new"))
+		return;
+
+	tap_fd = create_tap_napi_frags(TAP_NAME);
+	if (!ASSERT_GE(tap_fd, 0, "create_tap"))
+		goto out;
+
+	SYS(out, "ip link set dev " TAP_NAME " up");
+
+	ifindex = if_nametoindex(TAP_NAME);
+	if (!ASSERT_GT(ifindex, 0, "if_nametoindex"))
+		goto out;
+
+	err = bpf_xdp_attach(ifindex, bpf_program__fd(skel->progs.xdp_shrink),
+			     0, NULL);
+	if (!ASSERT_OK(err, "bpf_xdp_attach"))
+		goto out;
+
+	memset(head, 0, sizeof(head));
+	memset(frag1, 0x41, sizeof(frag1));
+	memset(frag2, 0x42, sizeof(frag2));
+	eth->h_proto = htons(ETH_P_IP);
+
+	iov[0].iov_base = head;  iov[0].iov_len = sizeof(head);
+	iov[1].iov_base = frag1; iov[1].iov_len = sizeof(frag1);
+	iov[2].iov_base = frag2; iov[2].iov_len = sizeof(frag2);
+
+	n = writev(tap_fd, iov, ARRAY_SIZE(iov));
+	ASSERT_EQ(n, sizeof(head) + sizeof(frag1) + sizeof(frag2), "writev");
+
+	wait_for_prog(skel);
+	/* the shrink has to free a frag, or the subtest tests nothing */
+	ASSERT_GT(skel->bss->frags_shrunk, 0, "frags_shrunk");
+
+	bpf_xdp_detach(ifindex, 0, NULL);
+out:
+	if (tap_fd >= 0)
+		close(tap_fd);
+	netns_free(ns);
+}
+
+struct veth_ns {
+	char name[NS_NAME_MAX_LEN];
+	struct netns_obj *obj;
+};
+
+/*
+ * Both veth ends live in their own namespace, so the traffic really crosses
+ * the pair and nothing is created in the caller's namespace. Call
+ * veth_cleanup() also when this fails.
+ */
+static int veth_setup(struct veth_ns *ns0, struct veth_ns *ns1)
+{
+	if (!ASSERT_OK(append_tid(ns0->name, NS_NAME_MAX_LEN), "append_tid ns0"))
+		return -1;
+	if (!ASSERT_OK(append_tid(ns1->name, NS_NAME_MAX_LEN), "append_tid ns1"))
+		return -1;
+
+	ns0->obj = netns_new(ns0->name, false);
+	if (!ASSERT_OK_PTR(ns0->obj, "netns_new ns0"))
+		return -1;
+	ns1->obj = netns_new(ns1->name, false);
+	if (!ASSERT_OK_PTR(ns1->obj, "netns_new ns1"))
+		return -1;
+
+	SYS(fail, "ip -n %s link add %s mtu 8000 type veth peer name %s mtu 8000",
+	    ns0->name, VETH_LOCAL, VETH_PEER);
+	SYS(fail, "ip -n %s link set %s netns %s", ns0->name, VETH_PEER,
+	    ns1->name);
+	SYS(fail, "ip -n %s link set %s address %s", ns0->name, VETH_LOCAL,
+	    VETH_LOCAL_MAC);
+	SYS(fail, "ip -n %s addr add %s/24 dev %s", ns0->name, VETH_LOCAL_IP,
+	    VETH_LOCAL);
+	SYS(fail, "ip -n %s link set %s up", ns0->name, VETH_LOCAL);
+	SYS(fail, "ip -n %s addr add %s/24 dev %s", ns1->name, VETH_PEER_IP,
+	    VETH_PEER);
+	SYS(fail, "ip -n %s link set %s up", ns1->name, VETH_PEER);
+
+	return 0;
+fail:
+	return -1;
+}
+
+static void veth_detach(const struct veth_ns *ns, const char *dev)
+{
+	struct nstoken *nstoken;
+	int ifindex;
+
+	if (!ns->obj)
+		return;
+
+	nstoken = open_netns(ns->name);
+	if (!nstoken)
+		return;
+
+	ifindex = if_nametoindex(dev);
+	if (ifindex)
+		bpf_xdp_detach(ifindex, 0, NULL);
+	close_netns(nstoken);
+}
+
+/*
+ * Detaching the XDP programs waits for the NAPI polls that may still run
+ * them, so a late packet of this subtest does not run one during the next.
+ * Freeing the namespaces then takes the veth pair.
+ */
+static void veth_cleanup(struct veth_ns *ns0, struct veth_ns *ns1)
+{
+	veth_detach(ns0, VETH_LOCAL);
+	veth_detach(ns1, VETH_PEER);
+	netns_free(ns1->obj);
+	netns_free(ns0->obj);
+}
+
+static int veth_attach(const char *ns, const char *dev, int prog_fd)
+{
+	struct nstoken *nstoken;
+	int ifindex, err;
+
+	nstoken = open_netns(ns);
+	if (!ASSERT_OK_PTR(nstoken, "open_netns"))
+		return -1;
+
+	ifindex = if_nametoindex(dev);
+	if (!ASSERT_GT(ifindex, 0, "if_nametoindex")) {
+		close_netns(nstoken);
+		return -1;
+	}
+
+	err = bpf_xdp_attach(ifindex, prog_fd, 0, NULL);
+	close_netns(nstoken);
+
+	return ASSERT_OK(err, "bpf_xdp_attach") ? 0 : -1;
+}
+
+/*
+ * The large ping is a linear skb with less than XDP_PACKET_HEADROOM of
+ * headroom, so veth copies it into its page_pool, and the bytes that do not
+ * fit in the first page end up in a frag.
+ */
+static void test_veth(struct xdp_shrink_frags *skel)
+{
+	struct veth_ns ns0 = { .name = "xdp_shrink_ns0-" };
+	struct veth_ns ns1 = { .name = "xdp_shrink_ns1-" };
+
+	if (veth_setup(&ns0, &ns1))
+		goto out;
+
+	if (veth_attach(ns0.name, VETH_LOCAL,
+			bpf_program__fd(skel->progs.xdp_shrink)))
+		goto out;
+
+	SYS_NOFAIL("ip netns exec %s ping -q -s 5000 -c 3 -W 1 %s",
+		   ns1.name, VETH_LOCAL_IP);
+
+	wait_for_prog(skel);
+	/* the shrink has to free a frag, or the subtest tests nothing */
+	ASSERT_GT(skel->bss->frags_shrunk, 0, "frags_shrunk");
+out:
+	veth_cleanup(&ns0, &ns1);
+}
+
+/*
+ * LOCAL copies the incoming skb and returns XDP_TX, so the buff is turned
+ * into an xdp_frame and bounced to PEER, which shrinks a frag of the frame.
+ * veth takes plain page references for the frame, so the page_pool mem type
+ * the buff ran with must not reach it, or PEER returns a plain page to a
+ * page_pool, which WARNs. Kernels from before the page_pool mem type on veth
+ * pass this too: their frames are MEM_TYPE_PAGE_SHARED already.
+ */
+static void test_veth_tx(struct xdp_shrink_frags *skel)
+{
+	struct veth_ns ns0 = { .name = "xdp_shrink_tx0-" };
+	struct veth_ns ns1 = { .name = "xdp_shrink_tx1-" };
+
+	if (veth_setup(&ns0, &ns1))
+		goto out;
+
+	/*
+	 * LOCAL bounces everything (incl. ARP) with XDP_TX, so pin a static
+	 * neighbour to let the ping's payload actually reach it.
+	 */
+	SYS(out, "ip -n %s neigh add %s lladdr %s dev %s nud permanent",
+	    ns1.name, VETH_LOCAL_IP, VETH_LOCAL_MAC, VETH_PEER);
+
+	if (veth_attach(ns0.name, VETH_LOCAL,
+			bpf_program__fd(skel->progs.xdp_tx)))
+		goto out;
+	if (veth_attach(ns1.name, VETH_PEER,
+			bpf_program__fd(skel->progs.xdp_shrink)))
+		goto out;
+
+	/*
+	 * Send more than one ping: page_pool notices a plain page returned
+	 * to it when it allocates from that page again.
+	 */
+	SYS_NOFAIL("ip netns exec %s ping -q -s 5000 -c 3 -W 1 %s",
+		   ns1.name, VETH_LOCAL_IP);
+
+	wait_for_prog(skel);
+	/* the shrink has to free a frag, or the subtest tests nothing */
+	ASSERT_GT(skel->bss->frags_shrunk, 0, "frags_shrunk");
+out:
+	veth_cleanup(&ns0, &ns1);
+}
+
+void serial_test_xdp_shrink_frags(void)
+{
+	struct xdp_shrink_frags *skel;
+
+	skel = xdp_shrink_frags__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "skel_open_load"))
+		return;
+
+	if (test__start_subtest("tun"))
+		run_subtest(test_tun, skel);
+	if (test__start_subtest("veth"))
+		run_subtest(test_veth, skel);
+	if (test__start_subtest("veth_tx"))
+		run_subtest(test_veth_tx, skel);
+
+	xdp_shrink_frags__destroy(skel);
+}
diff --git a/tools/testing/selftests/bpf/progs/xdp_shrink_frags.c b/tools/testing/selftests/bpf/progs/xdp_shrink_frags.c
new file mode 100644
index 000000000000..dd308a43c938
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/xdp_shrink_frags.c
@@ -0,0 +1,42 @@
+// SPDX-License-Identifier: GPL-2.0
+#include "vmlinux.h"
+#include <bpf/bpf_helpers.h>
+
+int frags_shrunk;
+
+SEC("xdp.frags")
+int xdp_shrink(struct xdp_md *ctx)
+{
+	void *data_end = (void *)(long)ctx->data_end;
+	void *data = (void *)(long)ctx->data;
+	bool had_frags;
+
+	/* the linear part is all of the buff unless it has frags */
+	had_frags = bpf_xdp_get_buff_len(ctx) > data_end - data;
+
+	/*
+	 * Shrinking by more than the last frag holds releases that frag as a
+	 * whole, as the memory type of the rxq info says: MEM_TYPE_PAGE_POOL
+	 * for an skb that generic XDP or veth copied into page_pool memory,
+	 * MEM_TYPE_PAGE_SHARED for the frame that veth_tx bounces to PEER.
+	 */
+	if (bpf_xdp_adjust_tail(ctx, -3000))
+		return XDP_PASS;
+
+	if (had_frags)
+		__sync_fetch_and_add(&frags_shrunk, 1);
+	return XDP_PASS;
+}
+
+SEC("xdp.frags")
+int xdp_tx(struct xdp_md *ctx)
+{
+	/*
+	 * Bounce the frame back. On veth this turns the buff into an
+	 * xdp_frame, which must not take over the page_pool mem type the
+	 * buff ran with.
+	 */
+	return XDP_TX;
+}
+
+char _license[] SEC("license") = "GPL";
-- 
2.98.0

