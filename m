Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713452;
	b=J9dchs4JYAw7MopZhvhXySoTydL80yYUGGC3C0+kUOayR9PVU0LwGRBlEZf1jBjZ5tpn
	 A0Oi2McDTtcfaOTFeqqhp39LKWHAUCbH7mXFxnAAzF9ZLq24iFX3UThO9qbZyf3vUX0Le
	 KDBMN5xcmFQTWIABrA6yZwK5BVtCUoHCR1ZQtVeSEb4uNKA3/nPWnaG2hevaSHOJ4y657
	 Jd6cnZ0fEzIT6eSTL2On3ZFCzUIwBtGi4nttLv8zBWIgrzkK0q+eARtZ8izRp5T6Oh9XO
	 UAcCZXJQS6/P5dpfggu62hG+3diJA4EVr024CrptXqnGxklrcDR1WJ5JERmmhVsRj3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713452;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZiDiPTCOx/leGG8GxZoLb3Di3JsUlIIm7QOwBr3AMBI=;
	b=U9Urqbiu1mcDU55pch4Nzc/WTF067+iVLvz4A30dYXO651AsFyYEEXrCYT9zkMyYBrIV
	 dNYRrh0DJ1hnTb3sbl6xTeAVimyVjLFBxmIk9OLcwkARQhU22kDXoRwF13D8mBXKkLq8F
	 5oRRnjBA9QlojYwyqn4fKnin1kicI/Fv9MjZs6AVdjCZMS1gxpeh2YGjJiTbX8tGHJKOA
	 32VdRQNidaYY1c6n5GyYUs7sYq5kdG0wvSqmNQB5MXUKETeWz93VOn5TCjDrc7SscXANE
	 9YFLN6mgHJYUZV6Ye7RhsIQpWUdn4u9KGfSNRNcsyVrxWLbBAaQ8HFWSnbLusAjmvpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=i54CxkTg;
	arc=none smtp.remote-ip=91.218.175.114
Received: from mta0.migadu.com (out-114.mta0.migadu.com [91.218.175.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0548606A336
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 07:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0548606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=i54CxkTg
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Bz/wMfqHQc+NxePxX0mH/79WQW97Z+fwPJrZmrI3sVc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796713447; v=1; x=1797318247;
 b=i54CxkTgr8G3f85w1HXGJE4CBcpJ63/BWGMlkQRKvi139Qg2CHTJhsp7sp/BsHx9rlGqCG27
 qHbC9dMipfFvYhhVfyJl+Lx5gkqjCxErvXdtbT5oR4Ku8iwGvBD65NNvbpiopIMR51xQbyosXfK
 OnHTrlUMhNzc6i9ad7fWB//I=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1424b3a56ef27a59;
	Tue, 08 Dec 2026 07:04:07 +0000
X-Mizu-Trace-ID: 1424b3a56ef27a59
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: bpf@vger.kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	Sechang Lim <rhkrqnwk98@gmail.com>,
	Mattia Meleleo <mattia.meleleo@coralogix.com>,
	Michal Luczaj <mhal@rbox.co>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf] bpf, sockmap: Disable the stream parser
Date: Tue,  8 Dec 2026 15:03:14 +0800
Message-ID: <20261208070355.151149-1-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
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

The stream parser of sockmap keeps producing bugs, and the fixes for
them keep uncovering new ones [1].

The parser has been there since sockmap was added, and a verdict prog
could not be attached without one. Commit ef5659280eb1 ("bpf, sockmap:
Allow skipping sk_skb parser program") dropped that requirement, a
verdict prog alone is enough now. We are not aware of any user of the
parser today. It also clones every skb, which is expensive and does not
fit sockmap's purpose of forwarding in the kernel.

Mark BPF_STREAM_PARSER as BROKEN, so it can't be enabled anymore.
Attaching a BPF_SK_SKB_STREAM_PARSER prog then fails with -EOPNOTSUPP,
as it does today on a kernel built without the option. The rest of
sockmap is not affected.

There is no Fixes tag on purpose. This does not need to be backported,
older kernels can keep the parser as it is.

The selftests that use the parser are removed only to keep CI working.
The rest of the cleanup, including the kernel code, will be done in
bpf-next.

[1] https://lore.kernel.org/bpf/DNATQZRSALHZ.3VEYGIOVIMDFN@gmail.com/

Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 net/Kconfig                                   |   1 +
 .../selftests/bpf/benchs/bench_sockmap.c      |  18 +-
 tools/testing/selftests/bpf/config            |   1 -
 .../selftests/bpf/prog_tests/sockmap_basic.c  |   4 -
 .../selftests/bpf/prog_tests/sockmap_listen.c |  85 +--
 .../selftests/bpf/prog_tests/sockmap_strp.c   | 485 ------------------
 .../selftests/bpf/progs/bench_sockmap_prog.c  |   7 -
 .../selftests/bpf/progs/test_sockmap_strp.c   |  60 ---
 tools/testing/selftests/bpf/test_maps.c       |  19 -
 tools/testing/selftests/bpf/test_sockmap.c    |  33 --
 10 files changed, 4 insertions(+), 709 deletions(-)
 delete mode 100644 tools/testing/selftests/bpf/prog_tests/sockmap_strp.c
 delete mode 100644 tools/testing/selftests/bpf/progs/test_sockmap_strp.c

diff --git a/net/Kconfig b/net/Kconfig
index 76ab44aa439a..eebce224536c 100644
--- a/net/Kconfig
+++ b/net/Kconfig
@@ -362,6 +362,7 @@ config BPF_STREAM_PARSER
 	depends on INET
 	depends on BPF_SYSCALL
 	depends on CGROUP_BPF
+	depends on BROKEN
 	select STREAM_PARSER
 	select NET_SOCK_MSG
 	help
diff --git a/tools/testing/selftests/bpf/benchs/bench_sockmap.c b/tools/testing/selftests/bpf/benchs/bench_sockmap.c
index cfc072aa7fff..633f9ade4add 100644
--- a/tools/testing/selftests/bpf/benchs/bench_sockmap.c
+++ b/tools/testing/selftests/bpf/benchs/bench_sockmap.c
@@ -43,7 +43,6 @@ enum SOCKMAP_ARG_FLAG {
 	ARG_FW_TX_PASS,
 	ARG_FW_TX_VERDICT_INGRESS,
 	ARG_FW_TX_VERDICT_EGRESS,
-	ARG_CTL_RX_STRP,
 	ARG_CONSUMER_DELAY_TIME,
 	ARG_PRODUCER_DURATION,
 };
@@ -109,7 +108,6 @@ static struct socmap_ctx {
 	int		file_size;
 	int		delay_consumer;
 	int		prod_run_time;
-	int		strp_size;
 } ctx = {
 	.prod_send	= 0,
 	.user_read	= 0,
@@ -118,7 +116,6 @@ static struct socmap_ctx {
 	.fds		= {0},
 	.delay_consumer = 0,
 	.prod_run_time	= 0,
-	.strp_size	= 0,
 };
 
 static void bench_sockmap_prog_destroy(void)
@@ -246,22 +243,14 @@ static void validate(void)
 
 static int setup_rx_sockmap(void)
 {
-	int verdict, pass, parser, map;
+	int verdict, pass, map;
 	int zero = 0, one = 1;
 	int err;
 
-	parser = bpf_program__fd(ctx.skel->progs.prog_skb_parser);
 	verdict = bpf_program__fd(ctx.skel->progs.prog_skb_verdict);
 	pass = bpf_program__fd(ctx.skel->progs.prog_skb_pass);
 	map = bpf_map__fd(ctx.skel->maps.sock_map_rx);
 
-	if (ctx.strp_size != 0) {
-		ctx.skel->bss->pkt_size = ctx.strp_size;
-		err = bpf_prog_attach(parser, map, BPF_SK_SKB_STREAM_PARSER, 0);
-		if (err)
-			return err;
-	}
-
 	if (RXMODE_BPF_VERDICT())
 		err = bpf_prog_attach(verdict, map, BPF_SK_SKB_STREAM_VERDICT, 0);
 	else if (RXMODE_BPF_PASS())
@@ -536,8 +525,6 @@ static const struct argp_option opts[] = {
 		"simple reserve-proxy mode, no bfp enabled"},
 	{ "rx-pass", ARG_FW_RX_PASS, NULL, 0,
 		"run bpf prog but no redir applied"},
-	{ "rx-strp", ARG_CTL_RX_STRP, "Byte", 0,
-		"enable strparser and set the encapsulation size"},
 	{ "rx-verdict-egress", ARG_FW_RX_VERDICT_EGRESS, NULL, 0,
 		"forward data with bpf(stream verdict)"},
 	{ "rx-verdict-ingress", ARG_FW_RX_VERDICT_INGRESS, NULL, 0,
@@ -569,9 +556,6 @@ static error_t parse_arg(int key, char *arg, struct argp_state *state)
 	case ARG_PRODUCER_DURATION:
 		ctx.prod_run_time = strtol(arg, NULL, 10);
 		break;
-	case ARG_CTL_RX_STRP:
-		ctx.strp_size = strtol(arg, NULL, 10);
-		break;
 	default:
 		return ARGP_ERR_UNKNOWN;
 	}
diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests/bpf/config
index 49dfe939467c..efd46c2b976b 100644
--- a/tools/testing/selftests/bpf/config
+++ b/tools/testing/selftests/bpf/config
@@ -7,7 +7,6 @@ CONFIG_BPF_JIT=y
 CONFIG_BPF_KPROBE_OVERRIDE=y
 CONFIG_BPF_LIRC_MODE2=y
 CONFIG_BPF_LSM=y
-CONFIG_BPF_STREAM_PARSER=y
 CONFIG_BPF_SYSCALL=y
 # CONFIG_BPF_UNPRIV_DEFAULT_OFF is not set
 CONFIG_CGROUP_BPF=y
diff --git a/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c b/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
index 1fef6ec2ba7a..aad8c7f8e147 100644
--- a/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
+++ b/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
@@ -1390,8 +1390,6 @@ void test_sockmap_basic(void)
 		test_sockmap_skb_verdict_attach_with_link();
 	if (test__start_subtest("sockmap msg_verdict progs query"))
 		test_sockmap_progs_query(BPF_SK_MSG_VERDICT);
-	if (test__start_subtest("sockmap stream_parser progs query"))
-		test_sockmap_progs_query(BPF_SK_SKB_STREAM_PARSER);
 	if (test__start_subtest("sockmap stream_verdict progs query"))
 		test_sockmap_progs_query(BPF_SK_SKB_STREAM_VERDICT);
 	if (test__start_subtest("sockmap skb_verdict progs query"))
@@ -1432,8 +1430,6 @@ void test_sockmap_basic(void)
 		test_sockmap_zc();
 	if (test__start_subtest("sockmap recover"))
 		test_sockmap_copied_seq(false);
-	if (test__start_subtest("sockmap recover with strp"))
-		test_sockmap_copied_seq(true);
 	if (test__start_subtest("sockmap tcp multi channels"))
 		test_sockmap_multi_channels(SOCK_STREAM);
 	if (test__start_subtest("sockmap udp multi channels"))
diff --git a/tools/testing/selftests/bpf/prog_tests/sockmap_listen.c b/tools/testing/selftests/bpf/prog_tests/sockmap_listen.c
index 235e1d56f044..008fafe6f683 100644
--- a/tools/testing/selftests/bpf/prog_tests/sockmap_listen.c
+++ b/tools/testing/selftests/bpf/prog_tests/sockmap_listen.c
@@ -727,24 +727,18 @@ static void test_skb_redir_to_connected(struct test_sockmap_listen *skel,
 					int sotype)
 {
 	int verdict = bpf_program__fd(skel->progs.prog_stream_verdict);
-	int parser = bpf_program__fd(skel->progs.prog_stream_parser);
 	int verdict_map = bpf_map__fd(skel->maps.verdict_map);
 	int sock_map = bpf_map__fd(inner_map);
 	int err;
 
-	err = xbpf_prog_attach(parser, sock_map, BPF_SK_SKB_STREAM_PARSER, 0);
-	if (err)
-		return;
 	err = xbpf_prog_attach(verdict, sock_map, BPF_SK_SKB_STREAM_VERDICT, 0);
 	if (err)
-		goto detach;
+		return;
 
 	redir_to_connected(family, sotype, sock_map, verdict_map,
 			   REDIR_INGRESS);
 
 	xbpf_prog_detach2(verdict, sock_map, BPF_SK_SKB_STREAM_VERDICT);
-detach:
-	xbpf_prog_detach2(parser, sock_map, BPF_SK_SKB_STREAM_PARSER);
 }
 
 static void test_msg_redir_to_connected(struct test_sockmap_listen *skel,
@@ -847,24 +841,18 @@ static void test_skb_redir_to_listening(struct test_sockmap_listen *skel,
 					int sotype)
 {
 	int verdict = bpf_program__fd(skel->progs.prog_stream_verdict);
-	int parser = bpf_program__fd(skel->progs.prog_stream_parser);
 	int verdict_map = bpf_map__fd(skel->maps.verdict_map);
 	int sock_map = bpf_map__fd(inner_map);
 	int err;
 
-	err = xbpf_prog_attach(parser, sock_map, BPF_SK_SKB_STREAM_PARSER, 0);
-	if (err)
-		return;
 	err = xbpf_prog_attach(verdict, sock_map, BPF_SK_SKB_STREAM_VERDICT, 0);
 	if (err)
-		goto detach;
+		return;
 
 	redir_to_listening(family, sotype, sock_map, verdict_map,
 			   REDIR_INGRESS);
 
 	xbpf_prog_detach2(verdict, sock_map, BPF_SK_SKB_STREAM_VERDICT);
-detach:
-	xbpf_prog_detach2(parser, sock_map, BPF_SK_SKB_STREAM_PARSER);
 }
 
 static void test_msg_redir_to_listening(struct test_sockmap_listen *skel,
@@ -903,74 +891,6 @@ static void test_msg_redir_to_listening_with_link(struct test_sockmap_listen *sk
 	bpf_link__destroy(link);
 }
 
-static void redir_partial(int family, int sotype, int sock_map, int parser_map)
-{
-	int c0 = -1, c1 = -1, p0 = -1, p1 = -1;
-	int err, n, key, value;
-	char buf[] = "abc";
-
-	key = 0;
-	value = sizeof(buf) - 1;
-	err = xbpf_map_update_elem(parser_map, &key, &value, 0);
-	if (err)
-		return;
-
-	err = create_socket_pairs(family, sotype | SOCK_NONBLOCK, &c0, &c1,
-				  &p0, &p1);
-	if (err)
-		goto clean_parser_map;
-
-	err = add_to_sockmap(sock_map, p0, p1);
-	if (err)
-		goto close;
-
-	n = xsend(c1, buf, sizeof(buf), 0);
-	if (n == -1)
-		goto close;
-	if (n < sizeof(buf))
-		FAIL("incomplete write");
-
-	n = xrecv_nonblock(c0, buf, sizeof(buf), 0);
-	if (n != sizeof(buf) - 1)
-		FAIL("expect %zu, received %d", sizeof(buf) - 1, n);
-
-close:
-	xclose(c0);
-	xclose(p0);
-	xclose(c1);
-	xclose(p1);
-
-clean_parser_map:
-	key = 0;
-	value = 0;
-	xbpf_map_update_elem(parser_map, &key, &value, 0);
-}
-
-static void test_skb_redir_partial(struct test_sockmap_listen *skel,
-				   struct bpf_map *inner_map, int family,
-				   int sotype)
-{
-	int verdict = bpf_program__fd(skel->progs.prog_stream_verdict);
-	int parser = bpf_program__fd(skel->progs.prog_stream_parser);
-	int parser_map = bpf_map__fd(skel->maps.parser_map);
-	int sock_map = bpf_map__fd(inner_map);
-	int err;
-
-	err = xbpf_prog_attach(parser, sock_map, BPF_SK_SKB_STREAM_PARSER, 0);
-	if (err)
-		return;
-
-	err = xbpf_prog_attach(verdict, sock_map, BPF_SK_SKB_STREAM_VERDICT, 0);
-	if (err)
-		goto detach;
-
-	redir_partial(family, sotype, sock_map, parser_map);
-
-	xbpf_prog_detach2(verdict, sock_map, BPF_SK_SKB_STREAM_VERDICT);
-detach:
-	xbpf_prog_detach2(parser, sock_map, BPF_SK_SKB_STREAM_PARSER);
-}
-
 static void test_reuseport_select_listening(int family, int sotype,
 					    int sock_map, int verd_map,
 					    int reuseport_prog)
@@ -1329,7 +1249,6 @@ static void test_redir(struct test_sockmap_listen *skel, struct bpf_map *map,
 	} tests[] = {
 		TEST(test_skb_redir_to_connected),
 		TEST(test_skb_redir_to_listening),
-		TEST(test_skb_redir_partial),
 		TEST(test_msg_redir_to_connected),
 		TEST(test_msg_redir_to_connected_with_link),
 		TEST(test_msg_redir_to_listening),
diff --git a/tools/testing/selftests/bpf/prog_tests/sockmap_strp.c b/tools/testing/selftests/bpf/prog_tests/sockmap_strp.c
deleted file mode 100644
index 1d7231728eaf..000000000000
--- a/tools/testing/selftests/bpf/prog_tests/sockmap_strp.c
+++ /dev/null
@@ -1,485 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-#include <error.h>
-#include <netinet/tcp.h>
-#include <test_progs.h>
-#include "sockmap_helpers.h"
-#include "test_skmsg_load_helpers.skel.h"
-#include "test_sockmap_strp.skel.h"
-
-#define STRP_PKT_HEAD_LEN 4
-#define STRP_PKT_BODY_LEN 6
-#define STRP_PKT_FULL_LEN (STRP_PKT_HEAD_LEN + STRP_PKT_BODY_LEN)
-
-static const char packet[STRP_PKT_FULL_LEN] = "head+body\0";
-static const int test_packet_num = 100;
-
-/* Current implementation of tcp_bpf_recvmsg_parser() invokes data_ready
- * with sk held if an skb exists in sk_receive_queue. Then for the
- * data_ready implementation of strparser, it will delay the read
- * operation if sk is held and EAGAIN is returned.
- */
-static int sockmap_strp_consume_pre_data(int p)
-{
-	int recvd;
-	bool retried = false;
-	char rcv[10];
-
-retry:
-	errno = 0;
-	recvd = recv_timeout(p, rcv, sizeof(rcv), 0, 1);
-	if (recvd < 0 && errno == EAGAIN && retried == false) {
-		/* On the first call, EAGAIN will certainly be returned.
-		 * A 1-second wait is enough for the workqueue to finish.
-		 */
-		sleep(1);
-		retried = true;
-		goto retry;
-	}
-
-	if (!ASSERT_EQ(recvd, STRP_PKT_FULL_LEN, "recv error or truncated data") ||
-	    !ASSERT_OK(memcmp(packet, rcv, STRP_PKT_FULL_LEN),
-				"data mismatch"))
-		return -1;
-	return 0;
-}
-
-static struct test_sockmap_strp *sockmap_strp_init(int *out_map, bool pass,
-						   bool need_parser)
-{
-	struct test_sockmap_strp *strp = NULL;
-	int verdict, parser;
-	int err;
-
-	strp = test_sockmap_strp__open_and_load();
-	*out_map = bpf_map__fd(strp->maps.sock_map);
-
-	if (need_parser)
-		parser = bpf_program__fd(strp->progs.prog_skb_parser_partial);
-	else
-		parser = bpf_program__fd(strp->progs.prog_skb_parser);
-
-	if (pass)
-		verdict = bpf_program__fd(strp->progs.prog_skb_verdict_pass);
-	else
-		verdict = bpf_program__fd(strp->progs.prog_skb_verdict);
-
-	err = bpf_prog_attach(parser, *out_map, BPF_SK_SKB_STREAM_PARSER, 0);
-	if (!ASSERT_OK(err, "bpf_prog_attach stream parser"))
-		goto err;
-
-	err = bpf_prog_attach(verdict, *out_map, BPF_SK_SKB_STREAM_VERDICT, 0);
-	if (!ASSERT_OK(err, "bpf_prog_attach stream verdict"))
-		goto err;
-
-	return strp;
-err:
-	test_sockmap_strp__destroy(strp);
-	return NULL;
-}
-
-/* Dispatch packets to different socket by packet size:
- *
- *                      ------  ------
- *                     | pkt4 || pkt1 |... > remote socket
- *  ------ ------     / ------  ------
- * | pkt8 | pkt7 |...
- *  ------ ------     \ ------  ------
- *                     | pkt3 || pkt2 |... > local socket
- *                      ------  ------
- */
-static void test_sockmap_strp_dispatch_pkt(int family, int sotype)
-{
-	int i, j, zero = 0, one = 1, recvd;
-	int err, map;
-	int c0 = -1, p0 = -1, c1 = -1, p1 = -1;
-	struct test_sockmap_strp *strp = NULL;
-	int test_cnt = 6;
-	char rcv[10];
-	struct {
-		char	data[7];
-		int	data_len;
-		int	send_cnt;
-		int	*receiver;
-	} send_dir[2] = {
-		/* data expected to deliver to local */
-		{"llllll", 6, 0, &p0},
-		/* data expected to deliver to remote */
-		{"rrrrr",  5, 0, &c1}
-	};
-
-	strp = sockmap_strp_init(&map, false, false);
-	if (!ASSERT_TRUE(strp, "sockmap_strp_init"))
-		return;
-
-	err = create_socket_pairs(family, sotype, &c0, &c1, &p0, &p1);
-	if (!ASSERT_OK(err, "create_socket_pairs()"))
-		goto out;
-
-	err = bpf_map_update_elem(map, &zero, &p0, BPF_NOEXIST);
-	if (!ASSERT_OK(err, "bpf_map_update_elem(p0)"))
-		goto out_close;
-
-	err = bpf_map_update_elem(map, &one, &p1, BPF_NOEXIST);
-	if (!ASSERT_OK(err, "bpf_map_update_elem(p1)"))
-		goto out_close;
-
-	err = setsockopt(c1, IPPROTO_TCP, TCP_NODELAY, &zero, sizeof(zero));
-	if (!ASSERT_OK(err, "setsockopt(TCP_NODELAY)"))
-		goto out_close;
-
-	/* deliver data with data size greater than 5 to local */
-	strp->data->verdict_max_size = 5;
-
-	for (i = 0; i < test_cnt; i++) {
-		int d = i % 2;
-
-		xsend(c0, send_dir[d].data, send_dir[d].data_len, 0);
-		send_dir[d].send_cnt++;
-	}
-
-	for (i = 0; i < 2; i++) {
-		for (j = 0; j < send_dir[i].send_cnt; j++) {
-			int expected = send_dir[i].data_len;
-
-			recvd = recv_timeout(*send_dir[i].receiver, rcv,
-					     expected, MSG_DONTWAIT,
-					     IO_TIMEOUT_SEC);
-			if (!ASSERT_EQ(recvd, expected, "recv_timeout()"))
-				goto out_close;
-			if (!ASSERT_OK(memcmp(send_dir[i].data, rcv, recvd),
-				       "data mismatch"))
-				goto out_close;
-		}
-	}
-out_close:
-	close(c0);
-	close(c1);
-	close(p0);
-	close(p1);
-out:
-	test_sockmap_strp__destroy(strp);
-}
-
-/* We have multiple packets in one skb
- * ------------ ------------ ------------
- * |  packet1  |   packet2  |  ...
- * ------------ ------------ ------------
- */
-static void test_sockmap_strp_multiple_pkt(int family, int sotype)
-{
-	int i, zero = 0;
-	int sent, recvd, total;
-	int err, map;
-	int c = -1, p = -1;
-	struct test_sockmap_strp *strp = NULL;
-	char *snd = NULL, *rcv = NULL;
-
-	strp = sockmap_strp_init(&map, true, true);
-	if (!ASSERT_TRUE(strp, "sockmap_strp_init"))
-		return;
-
-	err = create_pair(family, sotype, &c, &p);
-	if (err)
-		goto out;
-
-	err = bpf_map_update_elem(map, &zero, &p, BPF_NOEXIST);
-	if (!ASSERT_OK(err, "bpf_map_update_elem(zero, p)"))
-		goto out_close;
-
-	/* construct multiple packets in one buffer */
-	total = test_packet_num * STRP_PKT_FULL_LEN;
-	snd = malloc(total);
-	rcv = malloc(total + 1);
-	if (!ASSERT_TRUE(snd, "malloc(snd)") ||
-	    !ASSERT_TRUE(rcv, "malloc(rcv)"))
-		goto out_close;
-
-	for (i = 0; i < test_packet_num; i++) {
-		memcpy(snd + i * STRP_PKT_FULL_LEN,
-		       packet, STRP_PKT_FULL_LEN);
-	}
-
-	sent = xsend(c, snd, total, 0);
-	if (!ASSERT_EQ(sent, total, "xsend(c)"))
-		goto out_close;
-
-	/* try to recv one more byte to avoid truncation check */
-	recvd = recv_timeout(p, rcv, total + 1, MSG_DONTWAIT, IO_TIMEOUT_SEC);
-	if (!ASSERT_EQ(recvd, total, "recv(rcv)"))
-		goto out_close;
-
-	/* we sent TCP segment with multiple encapsulation
-	 * then check whether packets are handled correctly
-	 */
-	if (!ASSERT_OK(memcmp(snd, rcv, total), "data mismatch"))
-		goto out_close;
-
-out_close:
-	close(c);
-	close(p);
-	if (snd)
-		free(snd);
-	if (rcv)
-		free(rcv);
-out:
-	test_sockmap_strp__destroy(strp);
-}
-
-/* Test strparser with partial read */
-static void test_sockmap_strp_partial_read(int family, int sotype)
-{
-	int zero = 0, recvd, off;
-	int err, map;
-	int c = -1, p = -1;
-	struct test_sockmap_strp *strp = NULL;
-	char rcv[STRP_PKT_FULL_LEN + 1] = "0";
-
-	strp = sockmap_strp_init(&map, true, true);
-	if (!ASSERT_TRUE(strp, "sockmap_strp_init"))
-		return;
-
-	err = create_pair(family, sotype, &c, &p);
-	if (err)
-		goto out;
-
-	/* sk_data_ready of 'p' will be replaced by strparser handler */
-	err = bpf_map_update_elem(map, &zero, &p, BPF_NOEXIST);
-	if (!ASSERT_OK(err, "bpf_map_update_elem(zero, p)"))
-		goto out_close;
-
-	/* 1.1 send partial head, 1 byte header left */
-	off = STRP_PKT_HEAD_LEN - 1;
-	xsend(c, packet, off, 0);
-	recvd = recv_timeout(p, rcv, sizeof(rcv), MSG_DONTWAIT, 1);
-	if (!ASSERT_EQ(-1, recvd, "partial head sent, expected no data"))
-		goto out_close;
-
-	/* 1.2 send remaining head and body */
-	xsend(c, packet + off, STRP_PKT_FULL_LEN - off, 0);
-	recvd = recv_timeout(p, rcv, sizeof(rcv), MSG_DONTWAIT, IO_TIMEOUT_SEC);
-	if (!ASSERT_EQ(recvd, STRP_PKT_FULL_LEN, "expected full data"))
-		goto out_close;
-
-	/* 2.1 send partial head, 1 byte header left */
-	off = STRP_PKT_HEAD_LEN - 1;
-	xsend(c, packet, off, 0);
-
-	/* 2.2 send remaining head and partial body, 1 byte body left */
-	xsend(c, packet + off, STRP_PKT_FULL_LEN - off - 1, 0);
-	off = STRP_PKT_FULL_LEN - 1;
-	recvd = recv_timeout(p, rcv, sizeof(rcv), MSG_DONTWAIT, 1);
-	if (!ASSERT_EQ(-1, recvd, "partial body sent, expected no data"))
-		goto out_close;
-
-	/* 2.3 send remaining body */
-	xsend(c, packet + off, STRP_PKT_FULL_LEN - off, 0);
-	recvd = recv_timeout(p, rcv, sizeof(rcv), MSG_DONTWAIT, IO_TIMEOUT_SEC);
-	if (!ASSERT_EQ(recvd, STRP_PKT_FULL_LEN, "expected full data"))
-		goto out_close;
-
-out_close:
-	close(c);
-	close(p);
-
-out:
-	test_sockmap_strp__destroy(strp);
-}
-
-/* Test simple socket read/write with strparser + FIONREAD */
-static void test_sockmap_strp_pass(int family, int sotype, bool fionread)
-{
-	int zero = 0, pkt_size = STRP_PKT_FULL_LEN, sent, recvd, avail;
-	int err, map;
-	int c = -1, p = -1;
-	int test_cnt = 10, i;
-	struct test_sockmap_strp *strp = NULL;
-	char rcv[STRP_PKT_FULL_LEN + 1] = "0";
-
-	strp = sockmap_strp_init(&map, true, true);
-	if (!ASSERT_TRUE(strp, "sockmap_strp_init"))
-		return;
-
-	err = create_pair(family, sotype, &c, &p);
-	if (err)
-		goto out;
-
-	/* inject some data before bpf process, it should be read
-	 * correctly because we check sk_receive_queue in
-	 * tcp_bpf_recvmsg_parser().
-	 */
-	sent = xsend(c, packet, pkt_size, 0);
-	if (!ASSERT_EQ(sent, pkt_size, "xsend(pre-data)"))
-		goto out_close;
-
-	/* sk_data_ready of 'p' will be replaced by strparser handler */
-	err = bpf_map_update_elem(map, &zero, &p, BPF_NOEXIST);
-	if (!ASSERT_OK(err, "bpf_map_update_elem(p)"))
-		goto out_close;
-
-	/* consume previous data we injected */
-	if (sockmap_strp_consume_pre_data(p))
-		goto out_close;
-
-	/* Previously, we encountered issues such as deadlocks and
-	 * sequence errors that resulted in the inability to read
-	 * continuously. Therefore, we perform multiple iterations
-	 * of testing here.
-	 */
-	for (i = 0; i < test_cnt; i++) {
-		sent = xsend(c, packet, pkt_size, 0);
-		if (!ASSERT_EQ(sent, pkt_size, "xsend(c)"))
-			goto out_close;
-
-		recvd = recv_timeout(p, rcv, sizeof(rcv), MSG_DONTWAIT,
-				     IO_TIMEOUT_SEC);
-		if (!ASSERT_EQ(recvd, pkt_size, "recv_timeout(p)") ||
-		    !ASSERT_OK(memcmp(packet, rcv, pkt_size),
-				  "memcmp, data mismatch"))
-			goto out_close;
-	}
-
-	if (fionread) {
-		sent = xsend(c, packet, pkt_size, 0);
-		if (!ASSERT_EQ(sent, pkt_size, "second xsend(c)"))
-			goto out_close;
-
-		err = ioctl(p, FIONREAD, &avail);
-		if (!ASSERT_OK(err, "ioctl(FIONREAD) error") ||
-		    !ASSERT_EQ(avail, pkt_size, "ioctl(FIONREAD)"))
-			goto out_close;
-
-		recvd = recv_timeout(p, rcv, sizeof(rcv), MSG_DONTWAIT,
-				     IO_TIMEOUT_SEC);
-		if (!ASSERT_EQ(recvd, pkt_size, "second recv_timeout(p)") ||
-		    !ASSERT_OK(memcmp(packet, rcv, pkt_size),
-			      "second memcmp, data mismatch"))
-			goto out_close;
-	}
-
-out_close:
-	close(c);
-	close(p);
-
-out:
-	test_sockmap_strp__destroy(strp);
-}
-
-/* Test strparser with verdict mode */
-static void test_sockmap_strp_verdict(int family, int sotype)
-{
-	int zero = 0, one = 1, sent, recvd, off;
-	int err, map;
-	int c0 = -1, p0 = -1, c1 = -1, p1 = -1;
-	struct test_sockmap_strp *strp = NULL;
-	char rcv[STRP_PKT_FULL_LEN + 1] = "0";
-
-	strp = sockmap_strp_init(&map, false, true);
-	if (!ASSERT_TRUE(strp, "sockmap_strp_init"))
-		return;
-
-	/* We simulate a reverse proxy server.
-	 * When p0 receives data from c0, we forward it to c1.
-	 * From c1's perspective, it will consider this data
-	 * as being sent by p1.
-	 */
-	err = create_socket_pairs(family, sotype, &c0, &c1, &p0, &p1);
-	if (!ASSERT_OK(err, "create_socket_pairs()"))
-		goto out;
-
-	err = bpf_map_update_elem(map, &zero, &p0, BPF_NOEXIST);
-	if (!ASSERT_OK(err, "bpf_map_update_elem(p0)"))
-		goto out_close;
-
-	err = bpf_map_update_elem(map, &one, &p1, BPF_NOEXIST);
-	if (!ASSERT_OK(err, "bpf_map_update_elem(p1)"))
-		goto out_close;
-
-	sent = xsend(c0, packet, STRP_PKT_FULL_LEN, 0);
-	if (!ASSERT_EQ(sent, STRP_PKT_FULL_LEN, "xsend(c0)"))
-		goto out_close;
-
-	recvd = recv_timeout(c1, rcv, sizeof(rcv), MSG_DONTWAIT,
-			     IO_TIMEOUT_SEC);
-	if (!ASSERT_EQ(recvd, STRP_PKT_FULL_LEN, "recv_timeout(c1)") ||
-	    !ASSERT_OK(memcmp(packet, rcv, STRP_PKT_FULL_LEN),
-			  "received data does not match the sent data"))
-		goto out_close;
-
-	/* send again to ensure the stream is functioning correctly. */
-	sent = xsend(c0, packet, STRP_PKT_FULL_LEN, 0);
-	if (!ASSERT_EQ(sent, STRP_PKT_FULL_LEN, "second xsend(c0)"))
-		goto out_close;
-
-	/* partial read */
-	off = STRP_PKT_FULL_LEN / 2;
-	recvd = recv_timeout(c1, rcv, off, MSG_DONTWAIT,
-			     IO_TIMEOUT_SEC);
-	recvd += recv_timeout(c1, rcv + off, sizeof(rcv) - off, MSG_DONTWAIT,
-			      IO_TIMEOUT_SEC);
-
-	if (!ASSERT_EQ(recvd, STRP_PKT_FULL_LEN, "partial recv_timeout(c1)") ||
-	    !ASSERT_OK(memcmp(packet, rcv, STRP_PKT_FULL_LEN),
-			  "partial received data does not match the sent data"))
-		goto out_close;
-
-out_close:
-	close(c0);
-	close(c1);
-	close(p0);
-	close(p1);
-out:
-	test_sockmap_strp__destroy(strp);
-}
-
-static void test_sockmap_strp_parser_reject(void)
-{
-	struct test_sockmap_strp *strp = NULL;
-	int parser_mod, parser_ro, link;
-	int err, map;
-
-	strp = test_sockmap_strp__open_and_load();
-	if (!ASSERT_OK_PTR(strp, "test_sockmap_strp__open_and_load"))
-		return;
-
-	map = bpf_map__fd(strp->maps.sock_map);
-	parser_mod = bpf_program__fd(strp->progs.prog_skb_parser_resize);
-	parser_ro = bpf_program__fd(strp->progs.prog_skb_parser);
-
-	err = bpf_prog_attach(parser_mod, map, BPF_SK_SKB_STREAM_PARSER, 0);
-	ASSERT_ERR(err, "bpf_prog_attach parser_mod");
-
-	link = bpf_link_create(parser_ro, map, BPF_SK_SKB_STREAM_PARSER, NULL);
-	if (!ASSERT_GE(link, 0, "bpf_link_create parser_ro"))
-		goto out;
-
-	err = bpf_link_update(link, parser_mod, NULL);
-	ASSERT_ERR(err, "bpf_link_update parser_mod");
-out:
-	if (link >= 0)
-		close(link);
-	test_sockmap_strp__destroy(strp);
-}
-
-void test_sockmap_strp(void)
-{
-	if (test__start_subtest("sockmap strp tcp pass"))
-		test_sockmap_strp_pass(AF_INET, SOCK_STREAM, false);
-	if (test__start_subtest("sockmap strp tcp v6 pass"))
-		test_sockmap_strp_pass(AF_INET6, SOCK_STREAM, false);
-	if (test__start_subtest("sockmap strp tcp pass fionread"))
-		test_sockmap_strp_pass(AF_INET, SOCK_STREAM, true);
-	if (test__start_subtest("sockmap strp tcp v6 pass fionread"))
-		test_sockmap_strp_pass(AF_INET6, SOCK_STREAM, true);
-	if (test__start_subtest("sockmap strp tcp verdict"))
-		test_sockmap_strp_verdict(AF_INET, SOCK_STREAM);
-	if (test__start_subtest("sockmap strp tcp v6 verdict"))
-		test_sockmap_strp_verdict(AF_INET6, SOCK_STREAM);
-	if (test__start_subtest("sockmap strp tcp partial read"))
-		test_sockmap_strp_partial_read(AF_INET, SOCK_STREAM);
-	if (test__start_subtest("sockmap strp tcp multiple packets"))
-		test_sockmap_strp_multiple_pkt(AF_INET, SOCK_STREAM);
-	if (test__start_subtest("sockmap strp tcp dispatch"))
-		test_sockmap_strp_dispatch_pkt(AF_INET, SOCK_STREAM);
-	if (test__start_subtest("sockmap strp parser reject pkt mod"))
-		test_sockmap_strp_parser_reject();
-}
diff --git a/tools/testing/selftests/bpf/progs/bench_sockmap_prog.c b/tools/testing/selftests/bpf/progs/bench_sockmap_prog.c
index 079bf3794b3a..19a95501fb9a 100644
--- a/tools/testing/selftests/bpf/progs/bench_sockmap_prog.c
+++ b/tools/testing/selftests/bpf/progs/bench_sockmap_prog.c
@@ -6,7 +6,6 @@
 long process_byte = 0;
 int  verdict_dir = 0;
 int  dropped = 0;
-int  pkt_size = 0;
 struct {
 	__uint(type, BPF_MAP_TYPE_SOCKMAP);
 	__uint(max_entries, 20);
@@ -21,12 +20,6 @@ struct {
 	__type(value, int);
 } sock_map_tx SEC(".maps");
 
-SEC("sk_skb/stream_parser")
-int prog_skb_parser(struct __sk_buff *skb)
-{
-	return pkt_size;
-}
-
 SEC("sk_skb/stream_verdict")
 int prog_skb_verdict(struct __sk_buff *skb)
 {
diff --git a/tools/testing/selftests/bpf/progs/test_sockmap_strp.c b/tools/testing/selftests/bpf/progs/test_sockmap_strp.c
deleted file mode 100644
index fe88fa6d40bc..000000000000
--- a/tools/testing/selftests/bpf/progs/test_sockmap_strp.c
+++ /dev/null
@@ -1,60 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-#include <linux/bpf.h>
-#include <bpf/bpf_helpers.h>
-#include <bpf/bpf_endian.h>
-int verdict_max_size = 10000;
-struct {
-	__uint(type, BPF_MAP_TYPE_SOCKMAP);
-	__uint(max_entries, 20);
-	__type(key, int);
-	__type(value, int);
-} sock_map SEC(".maps");
-
-SEC("sk_skb/stream_verdict")
-int prog_skb_verdict(struct __sk_buff *skb)
-{
-	__u32 one = 1;
-
-	if (skb->len > verdict_max_size)
-		return SK_PASS;
-
-	return bpf_sk_redirect_map(skb, &sock_map, one, 0);
-}
-
-SEC("sk_skb/stream_verdict")
-int prog_skb_verdict_pass(struct __sk_buff *skb)
-{
-	return SK_PASS;
-}
-
-SEC("sk_skb/stream_parser")
-int prog_skb_parser(struct __sk_buff *skb)
-{
-	return skb->len;
-}
-
-SEC("sk_skb/stream_parser")
-int prog_skb_parser_partial(struct __sk_buff *skb)
-{
-	/* agreement with the test program on a 4-byte size header
-	 * and 6-byte body.
-	 */
-	if (skb->len < 4) {
-		/* need more header to determine full length */
-		return 0;
-	}
-	/* return full length decoded from header.
-	 * the return value may be larger than skb->len which
-	 * means framework must wait body coming.
-	 */
-	return 10;
-}
-
-SEC("sk_skb/stream_parser")
-int prog_skb_parser_resize(struct __sk_buff *skb)
-{
-	bpf_skb_change_tail(skb, skb->len, 0);
-	return skb->len;
-}
-
-char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/test_maps.c b/tools/testing/selftests/bpf/test_maps.c
index 6a2641ee7897..27453b19a8fb 100644
--- a/tools/testing/selftests/bpf/test_maps.c
+++ b/tools/testing/selftests/bpf/test_maps.c
@@ -905,13 +905,6 @@ static void test_sockmap(unsigned int tasks, void *data)
 		goto out_sockmap;
 	}
 
-	err = bpf_prog_attach(parse_prog, map_fd_rx,
-		      BPF_SK_SKB_STREAM_PARSER, 0);
-	if (err) {
-		printf("Failed stream parser bpf prog attach\n");
-		goto out_sockmap;
-	}
-
 	err = bpf_prog_attach(verdict_prog, map_fd_rx,
 			      BPF_SK_SKB_STREAM_VERDICT, 0);
 	if (err) {
@@ -1046,12 +1039,6 @@ static void test_sockmap(unsigned int tasks, void *data)
 	}
 
 	/* Test having multiple maps open and set with programs on same fds */
-	err = bpf_prog_attach(parse_prog, fd,
-			      BPF_SK_SKB_STREAM_PARSER, 0);
-	if (err) {
-		printf("Failed fd bpf parse prog attach\n");
-		goto out_sockmap;
-	}
 	err = bpf_prog_attach(verdict_prog, fd,
 			      BPF_SK_SKB_STREAM_VERDICT, 0);
 	if (err) {
@@ -1112,12 +1099,6 @@ static void test_sockmap(unsigned int tasks, void *data)
 		goto out_sockmap;
 	}
 
-	err = bpf_prog_detach2(parse_prog, map_fd_rx, BPF_SK_SKB_STREAM_PARSER);
-	if (err) {
-		printf("Failed parser prog detach\n");
-		goto out_sockmap;
-	}
-
 	err = bpf_prog_detach2(verdict_prog, map_fd_rx, BPF_SK_SKB_STREAM_VERDICT);
 	if (err) {
 		printf("Failed parser prog detach\n");
diff --git a/tools/testing/selftests/bpf/test_sockmap.c b/tools/testing/selftests/bpf/test_sockmap.c
index aaf2050e8845..05cb6c1aa6ae 100644
--- a/tools/testing/selftests/bpf/test_sockmap.c
+++ b/tools/testing/selftests/bpf/test_sockmap.c
@@ -950,16 +950,6 @@ static int run_options(struct sockmap_options *options, int cg_fd,  int test)
 		goto run;
 
 	/* Attach programs to sockmap */
-	if (!txmsg_omit_skb_parser) {
-		links[0] = bpf_program__attach_sockmap(progs[0], map_fd[0]);
-		if (!links[0]) {
-			fprintf(stderr,
-				"ERROR: bpf_program__attach_sockmap (sockmap %i->%i): (%s)\n",
-				bpf_program__fd(progs[0]), map_fd[0], strerror(errno));
-			return -1;
-		}
-	}
-
 	links[1] = bpf_program__attach_sockmap(progs[1], map_fd[0]);
 	if (!links[1]) {
 		fprintf(stderr, "ERROR: bpf_program__attach_sockmap (sockmap): (%s)\n",
@@ -1695,27 +1685,6 @@ static void test_txmsg_cork(int cgrp, struct sockmap_options *opt)
 	test_send(opt, cgrp);
 }
 
-static void test_txmsg_ingress_parser(int cgrp, struct sockmap_options *opt)
-{
-	txmsg_pass = 1;
-	skb_use_parser = 512;
-	opt->iov_length = 256;
-	opt->iov_count = 1;
-	opt->rate = 2;
-	test_exec(cgrp, opt);
-}
-
-static void test_txmsg_ingress_parser2(int cgrp, struct sockmap_options *opt)
-{
-	skb_use_parser = 10;
-	opt->iov_length = 20;
-	opt->iov_count = 1;
-	opt->rate = 1;
-	opt->check_recved_len = true;
-	test_exec(cgrp, opt);
-	opt->check_recved_len = false;
-}
-
 char *map_names[] = {
 	"sock_map",
 	"sock_map_txmsg",
@@ -1781,8 +1750,6 @@ struct _test test[] = {
 	{"txmsg test pull-data", test_txmsg_pull},
 	{"txmsg test pop-data", test_txmsg_pop},
 	{"txmsg test push/pop data", test_txmsg_push_pop},
-	{"txmsg test ingress parser", test_txmsg_ingress_parser},
-	{"txmsg test ingress parser2", test_txmsg_ingress_parser2},
 };
 
 static int check_whitelist(struct _test *t, struct sockmap_options *opt)
-- 
2.43.0

