Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612722;
	b=4QmBtNA7cCaQxrhNnGyBfmnXZvK21P9Fz/Ir4Ijsp6z/mMO60cwOmwMnLKEhBsXHNoy7
	 qxqIgsxuRGh5wQ6TsDuD/2HQUIPPGW2DGirMcLbWqTjMeGKezHCIc6btK2R2XV62DDnyh
	 uiMnPEphqYcdI5VkJa+MStJ6Hgc3MBwaSn4KzbkaHsXJPSsyhdC0OnCLoWWVA0CP+WSA1
	 7DcePH2fKYezFJUe1f6KzJfoIY4eTZ9ppkYKSw8XBuDEShRHbH4VoQ2TQDnYl5q+SffmB
	 bMOu6gRCThoa/Aq6l2BLSaObPbYHg8crign/COov5Y0JH28bQIk1e6uyEZH+bJG3/XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j4U3NlZvTN7DaiubpHYr3lXcTgVBiYHGzkIAg3vXqdk=;
	b=lQDFAYsWdXaM4jRyT6MAozIx8MNGR8Zzu/DSbhzwuc78hxPtZM974E27VAmwp0fhFgWB
	 wmQGj1JTW3kZHLIBmmQe0OXkylsEhoUSr1zJ2ShnlfL4ebfMEG90svbQrCXxOjBHX1lP3
	 wT2DJyQ2bx0E4PQ+MGQnbEL/YBQB/YGZ6lidsSMhZ9oFZZsm4faUDKZMq/suRaJpgkZP9
	 p0fUtaUmwzUZUNyGptB5eDgWLmOEXtZuwSucRyMbp0WlVtAh2swwkg6hiuUAjyhQMeUdF
	 8h6Kd6jWIaiQZmaGmaYLCyzxRhThZmars3KnZqrfpx0+3vMvlvUUOtn+VySpQqHA5jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+nRPIf6;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A423A606A31F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 03:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A423A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+nRPIf6
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8dff56e9033so551844b3a.0
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 19:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796612721; x=1797217521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j4U3NlZvTN7DaiubpHYr3lXcTgVBiYHGzkIAg3vXqdk=;
        b=f+nRPIf6U/ShdaVag+u1gCnf8OjIEAdyY725krPWLzFvbeodmbL5i+NwcV3he0X4zY
         3K5450Kw5CoBSjRARcliGFIUvCEZhkhYLLT8ABnFuZFaeagBtILkUJVqEa++7ZU4ty+4
         PhieV9Yolu9CqP3FYp5U/fhYgDnzQ6Wipv+4J43lkWWymsRMrFnrKLh/EnV8AnO9Oh6N
         8S4ZhSoKi6EK2NvzsMNmFUOrhry9W4xjTdpusNHoHGylNPoEgpRc+PcyHc4f3SmM25BT
         CKSUS0hGFxkR3IYVdzlzqBL8J2BFuMBdIjDqZwQf86IKiOYxtn5m74SUOpnZdE5nhwRz
         zdWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612721; x=1797217521;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j4U3NlZvTN7DaiubpHYr3lXcTgVBiYHGzkIAg3vXqdk=;
        b=pG0Gcc9PzmRtydxYwD9VZKv9nN0IhR7dEDzbTyWLBVfBoj7L7iA5UlbB+/Y8RH8ljZ
         WcOFiQDbAIZ8umNhhaK1VohaYMCSgT1qZMDmEj/8LgbCGKfKmy3LdHGfzFbSPnRtxB2u
         cIo8l1Mrf8NDrgVdwqXeqYULCEEsEFcvB8Wn/sBmx668tclD0GGJTw0JZQBrdbPALjKd
         wUj2NreaEgroStFzl+319fOsTEdOhK/9rTY2AD31FxKWHSew7EjeKLPg6iM/p9gFIcE5
         XHFdwZhBFHp881ikgl3aA04nus5Ct+AH+qGmlFYJKq/apQ03WrDEIN9q4zyTG3ICZ7XI
         4y1w==
X-Gm-Message-State: AB4q+uErznopff2c5CkIIQ7h0kRV8kkzQDYCjQ8YIGWW7/WMto+uXG0b
	6MZ5r4i/8iSdEoo/ZrZDrhJCK1l0KEZl2PhTjgm7cHZts1naOns6GLWyU7LmeQ==
X-Gm-Gg: AZFdTZfBbqEsiJGjW1CWpXnE6BUfxkTDmACri8F45W8jQd0LTvNEmHZgqDRTPIiwwqS
	IUuKdX0uoC0Smtx/uxNdpNbyU9EuaqfU4P1vzYj7wumKnLnCtmVUPVlzw+HW7n+0YudsntBH0WU
	cib4M62SKUP0whZtJVTx2lqhp2pcsFzXjSnxoqXCIL8cPa2QQtbrfX6OUtU/3qjOwICvu9xk+mm
	zjYdWSSu3QSUuLZw4hFV9wcFewpp7xFNVSabdh6SDqvdBv+lTdcu4m46Nkf4PLZEL5PLwGoIa8d
	8imZLnSbgriERpeNiNkyG6G9DodHjKQ+6GYFl9Xjxw1aqIhi1E769N3hknsDNZBeQK7dlZ5ZEkB
	jiLroywgH7/TR85jptEwUgwywT/6Qeum4RnLbTeJ2i91jJAv6KFCixQazQ8rhsmxO39g8kXwJ40
	iW5Go4ZtrrCYW0D30twFjZp4g0Ljo/xc+aXt/cAqg04w2nJU32RmcMg80NWHRtAL9yLi3nFGPJH
	UesgruM6h3a04WTsVwuNmzESxTWNyFpp4Oy7rX74DI/0NlMiCNoV/Y2L5iV1IMDNdYn4O3/kB66
	T2bbvZBe2VRG5XHPywqTisXAldwv1K4n0T8ALoTaSFuWXQ47HfdSISLIAvknaT5Ipdh7T/kl6ai
	bhQ2/tpsOuzBbFqMdG7hlGxOcIIa4WD/cvb0KYxYnXabbGWd+Axqt6Ed6fr2OnZWutE+l2ie17L
	jY7yW7/MrTvk9e26QAE5o=
X-Received: by 2002:a17:90b:5483:b0:3b3:c2bf:de33 with SMTP id 98e67ed59e1d1-3b5e06bb84amr8049670a91.40.1796612720708;
        Sun, 06 Dec 2026 19:05:20 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc36965sm14463375a91.8.2026.12.06.19.05.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:05:20 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	puranjay@kernel.org,
	xukuohai@huaweicloud.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH bpf-next 4/7] bpf, x86: Use return thunk for ITS only where it's needed
Date: Mon,  7 Dec 2026 03:04:51 +0000
Message-ID: <20261207030454.1522917-5-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
References: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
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

From: Alexei Starovoitov <ast@kernel.org>

The ITS mitigation needs the return thunk only when 'ret' is in the lower
half of a cache line. JIT emits the jump to the thunk for every return.

Ask cpu_wants_rethunk_at(), as ftrace and static calls do. Pad plain 'ret'
with int3 to the size of the jump. Otherwise the size of the code would
depend on its address and JIT would not converge.

24 nested calls take 47 ns instead of 100 ns on Icelake.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 arch/x86/net/bpf_jit_comp.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index d990abbc77be..3c492c055f80 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -796,8 +796,11 @@ static void emit_return(u8 **pprog, u8 *ip)
 {
 	u8 *prog = *pprog;
 
-	if (cpu_wants_rethunk()) {
+	if (cpu_wants_rethunk_at(ip)) {
 		emit_jump(&prog, x86_return_thunk, ip);
+	} else if (cpu_wants_rethunk()) {
+		/* The size must not depend on the address */
+		EMIT1_off32(0xC3, 0xCCCCCCCC);	/* ret; int3 */
 	} else {
 		EMIT1(0xC3);		/* ret */
 		if (IS_ENABLED(CONFIG_MITIGATION_SLS))
