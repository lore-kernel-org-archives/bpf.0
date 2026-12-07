Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679774;
	b=SXjpyEA95SlCOC30VqEaVR3aIqZVg2WIGaXWy2jir4SuwW9o9Aub6uKT9o7dMQ/vxyI4
	 ddqLt8V2Oi32De/UY5YoaSSVUujQSJEhLIXki13BOLcc5qOs4qzJAjfnPb5VudwL4+Du1
	 ghgLa6rtUZXSCDBUsngCeMy4H7LFuQw6JZZ0+i7OiiW/bl7bk3eFgvhab7pU7jA/AUCC2
	 UPkJnuH8Jz+kryoW9bFK9zfpSOH6AhlkS1UKjnMQ8InWHTbYUhFVSGLQPnF4IOJoB2q0C
	 L3DCm99msizAeYMPFWHmH6W543T0Y2iJIvYJeSgmI7NKb0q57+HLns/grWEcNa3lKHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679774;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=+FmOdBV3Lw3krUeayIyfs2abbqCLO80iFtAv1YG+J98=;
	b=cEhPpg/jA64yabpeM3R/pXCPiDXsKxDIIp2n6YL9f2aElnHH7LSRp4vIwvpLN8IHBn2y
	 dxnDQ5z+esH3dlnX+/uBUgC++6CP8BupMBW6lLOcCfG55G3/SLdzbHwBSHpydz530/T0u
	 YPFLcGP98KETKw1LbJZDzat21Dr7Fneqk3u6SxM/uMk11DIDSIMinbkZ9YNs4oy2O+nsn
	 xhKhw7mzCgX15KGmbEMBw8GC5Fdexp74e6ioMxjnzfdpS7brz5shpuLMDIbrINjKo/wUE
	 VAo5rDSgN1TC7rSpR2l/EXQ9UbkTjYyX4g6t5CJrPSFxx107bIrBmJn13KPY8PxP9EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfiK8Oso;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253E4606A330;
	Mon,  7 Dec 2026 21:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfiK8Oso
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C67A1F00A04;
	Mon,  7 Dec 2026 21:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679773;
	bh=+FmOdBV3Lw3krUeayIyfs2abbqCLO80iFtAv1YG+J98=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=bfiK8OsoJ+dcqXlrudYE3pcq1Q9Ybw528RgkuUgCQobOV9YSZ9lde35v8K1wN/GX8
	 NVBPA0/Bl1xdP24rAominiNm7jPswgcDMBnbvcvQbyl0PysNgWaInWC/MsbZ2Jc2R6
	 R/MEPBuSfxEJUz9oYANGqShu7jaXKnEL7gB1BhHMTAkjqBwZaTk2Sf160vszPA/s4F
	 LEg6gnC9a5EWACYq46IHLiwqWjHPD7glnWDQ2qejstVeHnf07HVfvseCPj/uOQbSUT
	 lAAlb3qqvyHbAi1OfYARW/ZZY4ulgH2ZL6daMdbHRLqrC/wGlIVyTBrPeWgGQet+QV
	 EA3mPvhTqqD7w==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 14D72780043;
	Mon,  7 Dec 2026 16:42:53 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:42:53 -0500
X-ME-Sender: <xms:XCgXayTaaqh6HY3TYfhyqwTEuRcORfDBqRg2FpmB5bxwyOnHtJvmoA>
    <xme:XCgXaykNOuJPVmHw6FmRtBpYXwTzhfIxGyeUxMm3P5p81wckS9sBPUfDpfbtWkpCt
    9MZvFvK75xxossGv0aGI1YZuL8g3HrDawoYI81IZ5PWMquOWV1OA5E>
X-ME-Proxy-Cause: dmFkZTFxMcolsHKho6jBlULrpbT9oJ0s0Fc1SSCDtLCbVuBuGuGIS9Tq8NHS3yk8vzZFc5
    r1MB/onAJzx+2p0twFjkmFjSvmzsa6AhhnqyPX/hgZsEiSUNqcw97kiOHt6FL6jCllItQk
    +KErYj+LvW7S/w9G3G2SHHQmsfZfKN4ctWQ40NaIiS5dhTQEsHLDcYSi3s4BcTbUvgd8sK
    fOhrQxwNuPX76PppjWuciUZKmFQtQP4d1pyysysx29OLefaJlSuWZ+N4ZLUcyA9j/rtva0
    /NRycJLXMfCex4RFOM00/+sPDR1USMLsRqvvfWYaVNOGg8Z78ffdCdXTMt1IAiSIXQWjO0
    3jQNNTDymKOgnHGEcgS0ihwPXff5L2u0xBbXVYDvoTxcoDZuEABjxvUEarhAwk2OCzOJSK
    rE1oaMaC0ThYBK7o6gsKyHdaAPoM4Bps1EbgMr7Mp/DuVdF4P8qM0ocseX6xG/EuWDxjfF
    BYZBl9l3JKUL0ZZDGxEpKhO998DMdU577AECwMwnMwXWjMd+hpMmMSfoQAf6zPMQq9OGOO
    ZnnuvFpOBL5DUmVyXl5uH6/QItpr73iC5ymWYT6m7o738qhYjQrB8Dk8vrFdxXP9fOM8wp
    SSbj8MFkzrFqXH5/z8jQJ5taGGeqtyT3zbraAVzqsvoOMe+WsBTIuCrJ8aeQ
X-ME-Proxy: <xmx:XSgXazZWSTdO8Z2exHmK2vv3mi0wsv9MqeNx-8RwjAJN7mRxgV0pkw>
    <xmx:XSgXa91Kv7q8rp4G82cATbT5IgTTNMw0XCTx0a9AtjXLD_D7_pNNCQ>
    <xmx:XSgXa0qUYlqGlNp17zCIKHkz8cKPtokuhpCiOeKdnDMAj8mWR-gOmQ>
    <xmx:XSgXa2zODUahoU4lo_NmEsjXSfK59eWyylEd-2H2_KPLOjbglnKt6Q>
    <xmx:XSgXa1A4MFdOhYe2ALbqgEcix7B8UlxLeZfLRfJ6utxN4-sMfqUl4oeG>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id D5D35F6008B; Mon,  7 Dec 2026 16:42:52 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AaFrYcZdFvaR
Date: Mon, 07 Dec 2026 16:42:32 -0500
From: "Chris Mason" <mason@kernel.org>
To: rostedt@goodmis.org, mhiramat@kernel.org, petr.pavlu@suse.com,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, mcgrof@kernel.org, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, jolsa@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261207201254.15208-5-mason@kernel.org>
In-Reply-To: <20261207201254.15208-1-mason@kernel.org>
References: <20261207201254.15208-1-mason@kernel.org>
Subject: [PATCH v2 4/4] bpf: Use strong_try_module_get()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

This is a cleanup. Raw tracepoint links and kprobe_multi links open-code
strong_try_module_get(), so call it instead.

Creating a kprobe_multi link on a module that is being unloaded now
fails with ENOENT instead of EINVAL.

Suggested-by: Petr Pavlu <petr.pavlu@suse.com>
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/trace/bpf_trace.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index dbe68a0805db9..edf4006b55e86 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -65,9 +65,7 @@ static struct bpf_raw_event_map *bpf_get_raw_tracepoint_module(const char *name)
 		for (i = 0; i < btm->module->num_bpf_raw_events; ++i) {
 			btp = &btm->module->bpf_raw_events[i];
 			if (!strcmp(btp->tp->name, name)) {
-				/* A failed load frees the module despite references */
-				if (btm->module->state == MODULE_STATE_LIVE &&
-				    try_module_get(btm->module))
+				if (!strong_try_module_get(btm->module))
 					ret = btp;
 				goto out;
 			}
@@ -2780,11 +2778,7 @@ static int get_modules_for_addrs(struct module ***mods, unsigned long *addrs, u3
 				skip_add = true;
 				break; /* scoped_guard */
 			}
-			/* A failed load frees the module despite references */
-			if (module_is_coming(mod))
-				err = -EBUSY;
-			else if (mod->state != MODULE_STATE_LIVE || !try_module_get(mod))
-				err = -EINVAL;
+			err = strong_try_module_get(mod);
 		}
 		if (skip_add)
 			continue;
