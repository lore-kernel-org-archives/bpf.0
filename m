Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497742;
	b=CWwursl0fgeXqJtcLXBAusjj7J3hubqmkrKAmJUb5iGbcNU5/ae1smqr/nwdjaag7h42
	 Qdinj2cBt6iz3zydKyOH8zianEkaCOjPr2eE180SJtm17AWPgvqv2Tz4DMp2iCbFMNJ9m
	 FxwkUlSyTQ+vm9KgkkxSFAFOpfl3Y8A9u+sTHZui1K+Sft0Wb/mOYlY7vUlWIYg29vJaL
	 znK+1fsZLDSRbliMpB8KKemCKJAiKaGMD6JJpiYX3weWv1bs5d1QHycKYGi4b7aXP0zEB
	 HNWeyPlB11nO6EsDBG8A/YY/fFV/tYzy95T4Fzwhk4shifirbmMoNtegOKAP4+HjAxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497742;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=SrdtbmAdXMi4wgaxppzIVVlGSr3MRdQI7Yh5votVSeo=;
	b=eEukhfDrg9uGNrY9oPqKNUU7YPjuoo+EuLn/lA0IUGCvzblwmvXCULkYu3ZvE2ts3r+d
	 GyQoIWn9D4OcQ3nBdeP1y6n2izi37SUfDv7ov/tfnZp2wPiQW03z8FrcxO1iuF+HUPhyM
	 Z2M1ctxvEFhpagJADIpi1pAECrumqQboXAOKy3EEQGad+MgI0UH1dDW36CcAWmcpnbgf2
	 DTUokAWEmHwXF0CbDdTHSXNwsaoaMFFqcLfsa+xKqrLyNP0DdIAnhlAT+nKQTxILLhEPk
	 tB2rr9v5aWsP7smcaPxjyXHDaEWx0pi7x53uX/IvgCfKgjwf5doMPTrXbNfqHaYXShA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=b3gxVvL7;
	arc=none smtp.remote-ip=136.175.108.89
Received: from mail-108-mta89.mxroute.com (mail-108-mta89.mxroute.com [136.175.108.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1959606A31F
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 22:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1959606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=b3gxVvL7
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta89.mxroute.com (ZoneMTA) with ESMTPSA id 1a2bed18e6b000b42b.01c
 for <bpf@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 22:42:14 +0000
X-Zone-Loop: 67a1e6b926d69a66b3037640e96ab5361e50fa0e7f73
Received: by filter007.mxroute.com (Postfix) id 4jyrts484fzWZpJ;
	Mon, 28 Dec 2026 22:42:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=SrdtbmAdXMi4wgaxppzIVVlGSr3MRdQI7Yh5votVSeo=; b=b3gxVv
	L738jjGRzNGLVEDfndOphHTpI1fSG1eMvyIovohA79nl+e+MoVK53rc3kMkbtbgT2nHdl+HzeecmN
	sHBMOPYTWnEv72HoFkEWr1nBi8I+7WkajMsdXEllKgADU3OObZlQhQCjmdFkBIAwpoQ0MVbOx0UOZ
	vOHLqg2NeZtDgPJhGZh9xL9XikvLb5j908xEHrjTNX6gD+BVmRcviRJIJFZ4atoaHs8i6kmmhkeQM
	w/kGb5TJifGsOF7zMn/O+BCbcziwK56t5H79YfiE52WXbjJ7pbp+eB7n3VdQCw2k85g+ydHy4Iz+w
	aN7HcIy7eSBewFIdaaU01wauqvOw==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xiJPt-00000005vJJ-3ijj;
	Mon, 28 Dec 2026 23:42:09 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
	Toshiaki Makita <toshiaki.makita1@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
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
	linux-kselftest@vger.kernel.org,
	Valentin D'Emmanuele <valentin@devling.xyz>
Subject: [PATCH net 4/4] selftests/bpf: connect with TCP through veth's XDP redirect
Date: Mon, 28 Dec 2026 23:41:07 +0100
Message-ID: <20261228224107.3297441-5-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228224107.3297441-1-valentin@devling.xyz>
References: <20261228224107.3297441-1-valentin@devling.xyz>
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
X-Authenticated-Id: valentin@devling.xyz

The redirect test only sends a ping, which does not use the checksum
offload. In native mode, TCP does not connect without the veth fix.

This patch was written and tested with the help of an AI coding
assistant; I reviewed it.

Signed-off-by: Valentin D'Emmanuele <valentin@devling.xyz>
---
 .../selftests/bpf/prog_tests/test_xdp_veth.c  | 29 ++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/test_xdp_veth.c b/tools/testing/selftests/bpf/prog_tests/test_xdp_veth.c
index 1675b32753..1429bf6746 100644
--- a/tools/testing/selftests/bpf/prog_tests/test_xdp_veth.c
+++ b/tools/testing/selftests/bpf/prog_tests/test_xdp_veth.c
@@ -16,7 +16,7 @@
  *  ---------------------------------------------
  *
  * Test cases:
- *  - [test_xdp_veth_redirect] : ping veth33 from veth11
+ *  - [test_xdp_veth_redirect] : ping veth33 from veth11, then connect with TCP
  *
  *    veth11             veth22              veth33
  *  (XDP_PASS)          (XDP_TX)           (XDP_PASS)
@@ -225,6 +225,29 @@ static void cleanup_network(struct net_configuration *net_config)
 		SYS_NOFAIL("ip netns del %s", net_config->veth_cfg[i].namespace);
 }
 
+static void connect_tcp(const char *src_ns, const char *dst_ns)
+{
+	struct nstoken *nstoken;
+	int srv, cli;
+
+	nstoken = open_netns(dst_ns);
+	if (!ASSERT_OK_PTR(nstoken, "open dst netns"))
+		return;
+	srv = start_server(AF_INET, SOCK_STREAM, IP_DST, 0, 0);
+	close_netns(nstoken);
+	if (!ASSERT_OK_FD(srv, "start_server"))
+		return;
+
+	nstoken = open_netns(src_ns);
+	if (ASSERT_OK_PTR(nstoken, "open src netns")) {
+		cli = connect_to_fd(srv, 0);
+		close_netns(nstoken);
+		if (ASSERT_OK_FD(cli, "connect_to_fd"))
+			close(cli);
+	}
+	close(srv);
+}
+
 #define VETH_REDIRECT_SKEL_NB	3
 static void xdp_veth_redirect(u32 flags)
 {
@@ -307,6 +330,10 @@ static void xdp_veth_redirect(u32 flags)
 	ASSERT_OK(SYS_NOFAIL("ip netns exec %s ping -c 1 -W 1 %s > /dev/null",
 			     net_config.veth_cfg[0].namespace, IP_DST), "ping");
 
+	/* Unlike ping, TCP leaves its checksum to the device */
+	connect_tcp(net_config.veth_cfg[0].namespace,
+		    net_config.veth_cfg[2].namespace);
+
 destroy_xdp_redirect_map:
 	close_netns(nstoken);
 	xdp_redirect_map__destroy(xdp_redirect_map);
-- 
2.53.0

