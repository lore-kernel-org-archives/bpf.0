Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581966;
	b=TOx86uV/1rru8o/2Oe5NQX+BoTqB2nDIvoDAGSLE3sdTxdTTKBsy4eTC8f+dsO206VXq
	 0CT9WfPEhaacZjmpf70TZ7iY0zMbqe0WGf/Nktm5MyWPd3ty3l0My8bexs1iAu3Om8QfP
	 QljeL0GVqCvBj+3uJpcMf/k+QAb2k6e9Ls55BEy9yb/qTVf08Bf4/ABDCvMjXwTShsQq9
	 QDr7ENMDX4NJsahNnHyW0jFKGzOPyud6LfpHWHPcMrSxMl5bTimPBk+YSgLaaa+NTEqt+
	 ZM3j8Z9nzAndNZo6Tqx1Gt9TkrtbWw8lpD1toz9tFEwY7UTWeW3KWUY6JH/lM9ZyVUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581966;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/rwEO9c5CE0ktcBRIvJrfGzpYfi2F7NCHQThSMRqHvA=;
	b=K+li3K6mluMkQOc3H427blo/d2NVX3/atgB/Kc6paliyra5HEndCDSOI8AwbC5QOn/kh
	 +Q6L1LHe7yy0kNdV80jwCSsWDpZPW+aL2bw/QEOwiMq5FWItImZoYZiPBm8AaLt0KJR8Q
	 eWur6K4ZIK6G9SF/5emkKLaOx2FCycwv+GrnaS0gMcrYrySvnTwnmFwaXZJ16kNDZ98OL
	 +gPFO05H1LxXj1IOC8n8e0qAlyzmC8xOioqUXrhSlBGc++FJ5Rtw2gMJ1MjEhPklTyZDh
	 rPE4GYtFgWASdlWcFP8PhBTBAAr6onn9qoXDzPbdDpzsHceVS76wfJV+fLto+IE1LEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X30gvGsr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67409606A32E;
	Fri, 18 Dec 2026 08:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X30gvGsr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E2841F000DA;
	Fri, 18 Dec 2026 08:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581966;
	bh=/rwEO9c5CE0ktcBRIvJrfGzpYfi2F7NCHQThSMRqHvA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X30gvGsrhiXllfk+Kyrp7XgD6p0ZNWW2QrMGgCY2vV2Fi30jOx9bt4+d8pT/LUXOU
	 fzWfqkjMAT8j7+KgaGoVrUucevIDiI5cviSTr72REaNOs9+Ua44MPiIOuMYZPPbF9Q
	 KRE1SX/cZHyINvLr42A1PD0JzTzBOPK64xLRwOGWM6DJ+INhhRv1PWulN/vfOhRhd7
	 OvgAwk6hxRmUbj7lwId3Pl9LqyaDwv6I6Bpa4PglwbPNaTIEO+K5E4nO/jQJZMcN7F
	 iYU5TFeDFVdyjg+ZIVrbT4dLRMv4cO+x5TZnOydM1QBzSl4quL9M2nvSBf98GpXWRK
	 NS17IBViv8RNg==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Shuah Khan <shuah@kernel.org>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next 2/2] selftests: xsk: drop the zero-copy tailroom
Date: Fri, 18 Dec 2026 09:19:03 +0100
Message-ID: <20261218081905.831289-3-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218081905.831289-1-bjorn@kernel.org>
References: <20261218081905.831289-1-bjorn@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous patch gives zero-copy buffers the whole chunk, and the
UMEM headroom limit no longer counts the shared info. RX_DROPPED still
leaves room for the shared info when it sets the largest headroom, so
it no longer tests the limit. XDP_ADJUST_TAIL_GROW_MULTI_BUFF takes the
shared info off what the last fragment may grow by, but a fragment
never held it.

Drop the shared info from both cases, and with it the expected veth
failure of RX_DROPPED when the max_skb_frags sysctl is not 17.
RX_DROPPED now fails on kernels without the previous patch.

Signed-off-by: Björn Töpel <bjorn@kernel.org>
---

 tools/testing/selftests/drivers/net/xsk.py       | 11 +----------
 tools/testing/selftests/net/lib/xsk/test_xsk.c   | 10 ++++------
 tools/testing/selftests/net/lib/xsk/test_xsk.h   |  2 --
 tools/testing/selftests/net/lib/xsk/xskxceiver.c | 15 +--------------
 4 files changed, 6 insertions(+), 32 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/xsk.py b/tools/testing/selftests/drivers/net/xsk.py
index ebde81fa5140..62b64dec9afa 100755
--- a/tools/testing/selftests/drivers/net/xsk.py
+++ b/tools/testing/selftests/drivers/net/xsk.py
@@ -20,9 +20,7 @@ network namespace of its own. Each case runs with the local endpoint
 receiving in SKB and in DRV mode, e.g. test_xsk.drv_SEND_RECEIVE. The cases
 in VETH_XFAIL cannot pass over veth and are expected failures without being
 run. Only the initial network namespace has the net.core.max_skb_frags
-sysctl, so the remote endpoint assumes the default of 17. The cases in
-TAILROOM_CASES size the UMEM tailroom of each endpoint by its own value, so
-they are expected failures if the sysctl is not 17.
+sysctl, so the remote endpoint assumes the default of 17.
 
 With NETIF, the local endpoint runs in zero-copy mode once in each role that
 a case lists, e.g. test_xsk.rx_SEND_RECEIVE. It binds to the last queue of
@@ -97,9 +95,6 @@ VETH_XFAIL = {
     (None, "HW_SW_MIN_RING_SIZE"): "veth has no HW rings",
     (None, "HW_SW_MAX_RING_SIZE"): "veth has no HW rings",
 }
-# Cases not in VETH_XFAIL that size the UMEM tailroom by
-# net.core.max_skb_frags.
-TAILROOM_CASES = ("STAT_RX_DROPPED",)
 
 
 @dataclass
@@ -170,10 +165,6 @@ def _setup_veth(case):
 
     reason = VETH_XFAIL.get((case.mode, case.name),
                             VETH_XFAIL.get((None, case.name)))
-    if not reason and case.name in TAILROOM_CASES and \
-       max_skb_frags != DEFAULT_SKB_FRAGS:
-        reason = (f"the remote endpoint takes max_skb_frags as "
-                  f"{DEFAULT_SKB_FRAGS}, not {max_skb_frags}")
     if reason:
         raise KsftXfailEx(reason)
     # An skb takes a descriptor for its linear part and one per frag.
diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.c b/tools/testing/selftests/net/lib/xsk/test_xsk.c
index 2aadb95c61fa..e46a9c50bc51 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.c
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.c
@@ -2212,17 +2212,16 @@ int testapp_headroom(struct test_spec *test)
 int testapp_stats_rx_dropped(struct test_spec *test)
 {
 	struct xsk_umem_info *umem = test->ifobj_rx->xsk->umem;
-	u32 umem_tr = xsk_get_cap(test, umem_tailroom);
 
 	if (test->mode == TEST_MODE_ZC) {
 		ksft_print_msg("Can not run RX_DROPPED test for ZC mode\n");
 		return TEST_SKIP;
 	}
 
-	if (pkt_stream_replace_half(test, (MIN_PKT_SIZE * 3) + umem_tr, 0))
+	if (pkt_stream_replace_half(test, MIN_PKT_SIZE * 3, 0))
 		return TEST_FAILURE;
 	umem->frame_headroom = umem->frame_size -
-		XDP_PACKET_HEADROOM - (MIN_PKT_SIZE * 2) - umem_tr;
+		XDP_PACKET_HEADROOM - (MIN_PKT_SIZE * 2);
 	if (pkt_stream_receive_half(test))
 		return TEST_FAILURE;
 	test->ifobj_rx->validation_func = validate_rx_dropped;
@@ -2855,12 +2854,11 @@ int testapp_adjust_tail_grow_mb(struct test_spec *test)
 	 * pkt_len, expect that it will be broken down to 2 descs each
 	 * with 3k payload;
 	 *
-	 * 4k is truesize, 3k payload, 256 HR, 320 TR;
+	 * 4k is truesize, 3k payload, 256 HR;
 	 */
 	grow_size = XSK_UMEM__MAX_FRAME_SIZE -
 		    XSK_UMEM__LARGE_FRAME_SIZE -
-		    XDP_PACKET_HEADROOM -
-		    xsk_get_cap(test, umem_tailroom);
+		    XDP_PACKET_HEADROOM;
 	test->mtu = MAX_ETH_JUMBO_SIZE;
 
 	return testapp_adjust_tail(test, grow_size, XSK_UMEM__LARGE_FRAME_SIZE * 2);
diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.h b/tools/testing/selftests/net/lib/xsk/test_xsk.h
index 872e15206b48..341eebc42fe7 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.h
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.h
@@ -31,7 +31,6 @@
 #define USLEEP_MAX			10000
 
 #define MAX_SKB_FRAGS_PATH "/proc/sys/net/core/max_skb_frags"
-#define SMP_CACHE_BYTES_PATH "/sys/devices/system/cpu/cpu0/cache/index0/coherency_line_size"
 
 extern bool opt_verbose;
 /* The smallest test packet, set by xsk_set_flow() */
@@ -133,7 +132,6 @@ struct xsk_caps {
 	u32 flags;
 	u32 xdp_zc_max_segs;
 	u32 max_skb_frags;
-	u32 umem_tailroom;
 	u32 tx_max_pending;
 	u8 mac[ETH_ALEN];
 };
diff --git a/tools/testing/selftests/net/lib/xsk/xskxceiver.c b/tools/testing/selftests/net/lib/xsk/xskxceiver.c
index bc92de5e8323..04a85da566bd 100644
--- a/tools/testing/selftests/net/lib/xsk/xskxceiver.c
+++ b/tools/testing/selftests/net/lib/xsk/xskxceiver.c
@@ -519,7 +519,6 @@ static int setup_peer(struct ifobject *local, struct ifobject *shadow,
 
 int main(int argc, char **argv)
 {
-	u32 cache_line_size, max_frags, umem_tailroom;
 	struct ifobject *ifobj_tx, *ifobj_rx;
 	const struct test_spec *test_to_run;
 	struct ifobject *shadow_ifobj;
@@ -527,6 +526,7 @@ int main(int argc, char **argv)
 	struct xsk_peer *peer = NULL;
 	struct test_spec test = {};
 	int ret = TEST_FAILURE;
+	u32 max_frags;
 	u32 caps;
 	int err;
 
@@ -546,12 +546,6 @@ int main(int argc, char **argv)
 	/* Line-buffer stdout so verdicts reach a capturing launcher live. */
 	ksft_print_header();
 
-	cache_line_size = read_procfs_val(SMP_CACHE_BYTES_PATH);
-	if (!cache_line_size) {
-		ksft_print_msg("Can't get SMP_CACHE_BYTES from system, using default (64)\n");
-		cache_line_size = 64;
-	}
-
 	max_frags = read_procfs_val(MAX_SKB_FRAGS_PATH);
 	if (!max_frags) {
 		ksft_print_msg("Can't get MAX_SKB_FRAGS from system, using default (17)\n");
@@ -560,13 +554,6 @@ int main(int argc, char **argv)
 	ifobj_tx->caps.max_skb_frags = max_frags;
 	ifobj_rx->caps.max_skb_frags = max_frags;
 
-	/* 48 bytes is a part of skb_shared_info w/o frags array;
-	 * 16 bytes is sizeof(skb_frag_t)
-	 */
-	umem_tailroom = ALIGN(48 + (max_frags * 16), cache_line_size);
-	ifobj_tx->caps.umem_tailroom = umem_tailroom;
-	ifobj_rx->caps.umem_tailroom = umem_tailroom;
-
 	test_to_run = find_test(opt_run_test);
 	if (!test_to_run) {
 		ksft_print_msg("Error: test %u does not exist.\n", opt_run_test);
-- 
2.53.1

