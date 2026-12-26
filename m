Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291304;
	b=hTX6sc84io5962cOSZg5pMzQEVpPtJw9ywlpuECqNJhwMSoCM6fvsyfZ0uYTwrw044hd
	 PM5RCmPehFNKhWgf2ROo3R9Xt9U9Z8EZTJ/zOZoKs7V+3hIacczEhK5peUsrDpy2LBJjV
	 2pyJ3Zwn9C1ELL0HLphMG37wBKECEoNiqFG2ZiTOCyMaRnRrtne0HqLrpOQ4eHYXWG2yN
	 oqarQw6hiwnFIjIXPJMN+O756IsavnEMxv2E5R14nMH3Xw+z5cg0Du868HAnd0v0fUB5G
	 mE13ykuFUjNgUYwFfwlu/hSljFXEu6KJm4sgxWsydH+jdo24AyD+Rhu1SV/dQfqikYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oihTXMv2nzAXypyB/u5wPm4rYhvn/a+cqJ/rFt4AChk=;
	b=Gzdr5lPhK0LgXPaf4MpXC7KRuL10djKgQpJ3aoY/lLgGIh6qcwrGT1knuGhFjiRhdhi+
	 NHSj9YUeqyKS0iJKeECMdNUrEsJlEOWkJmGJMslRELlHSBAYxcLQbGnYmVB68kNNuypX0
	 qDf1tX43z5XOIe6A32Fts7rqsA7r8tfdLGB4MAT3boVJo2H5bue3kjlJm95aet0QS71W2
	 g33RB5KzJzzjIA/Qm93gHhcNewY7np7FafXDt/kO7307iEPOZP6Z0FhXe2H4Rus41XaiY
	 CPxVTkSeaAlU5+s24t/NS0pifnwDe0eMP2RVeBVF/pUwb744MxFIpUlsvYJyEQlBMIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=onvM6JL5;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25652606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 13:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25652606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=onvM6JL5
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso34230935e9.3
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 05:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798291302; x=1798896102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oihTXMv2nzAXypyB/u5wPm4rYhvn/a+cqJ/rFt4AChk=;
        b=onvM6JL5ynjw108Eam1M+pNWlyGHtan/E09eQ47+ttCy2ejTDzJQzeAiKQNSJ2MmFn
         e++iWVdRs2PH4oSfOjCpE8O6s/Lbj2jzYNo18LTtXcTIAJCwELL988o+GUTgLL3+NJf4
         6J9Rs9NCQLr9u8AxBKkazysr7c9izcLZxbtlc+KMmzmCTvXiP/wWjdGR2iZIUDNchWki
         G/5XRcnz0v81+KjwHd0P1BUEooqJfO2HJCNm7Wbrd5bPP+Uxofnrs+56Q+6PhKXyl1/c
         ATozzbwoIQFhZCml6qbn2p1AdxOE1cJXVHGF8h4PUvhNDtat0+ulG9Hr6bRz4PGYrUFV
         vUnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291302; x=1798896102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oihTXMv2nzAXypyB/u5wPm4rYhvn/a+cqJ/rFt4AChk=;
        b=VqARiZdqZXWuAd0mpF70hNYXoRkljphfs5ZukYZS0fg2sUmD2AdvrD1+dTHzwv+9sK
         heZu8b2yHQnT1Bm6WOPNwbrfWK2XtzclNQooyKoDUmj0ssDH4h6s2dd/Fk7X6XoymfPL
         HJ+77xIn3pIokmOIOSus7R8uwjoFf8FL9LOH4/t4H7niy0cQ3KKHR5tyEuhbfyfTyPtD
         ZfkmhC1Ct6QFTNQM89wCwqqBCm7hQ/qpPRVTQ0U9lLID9iyXmI5ACiB8MUFg5i67aC4V
         CT+6pudKOu07K+hUc5QtJ9ywoMlW4s/QivbkKCJ2xXfou3c0sreUG7UNsHzxJs3bpBys
         A9mw==
X-Gm-Message-State: AB4q+uE+socYGZaNBIgiQ7aTN7DWeiVUJ+Z939Gr9SlgjY1kxFDhp4sr
	15BqGoiWZYHjvJcuBcdeWpnLVxBwSk8ukx6BFsgM8U0KOFX0QvPuWVYqenh7F9j4HVpgihAmHkY
	iYiswhOwKogg=
X-Gm-Gg: AZFdTZeJpIq8V58dUk+p2bK5MGEjKjjFOShLIfD3S0NViFVBHFr50aJyaxtmCa/EMHK
	YezNqJKYm1UoMRUqyUeeFyRQvm63ZXZO5l1tlcbM9OZWZprAUyCH8S31yz9DDM5uwFefKwgHUrQ
	Qz9oDkTyffLtNkw0YYTfpZfEjqmuoZgtV5jO9QavteryuopAu4lYlLjYK5FPDlHIEm4K5O02LDC
	VM2+ItRY2DjbzofWx/e9m/uk+V5B0YWzM0weOT2iJ1IUqhf0p/8gBrEdhhHbP3XoEpO33Gn+yL9
	tF6K4qbUFDQuFyzBuOmjMB3R7QtFWxLbSP2edcJZTED63PWEsLNzTYm75pM5Qgj7xMD4hmVbqf4
	/4BJeK5PjQ9Z1/sCawjHG5mgCtkTK5RH8JDU7izhCE08DcIPpDU2T3KunEtExLqNFcn/PgHdZlQ
	iLCjJZNWfCXG6zMlh/DoMGNJACh325Vm+GPZY8+esK6RATbzzJ1egHhI3V4MACvx4K3sRQ+XNNk
	fK9axt6dewUzMBCrMu8DJEaQq1631nHwLV8JzjNp1+bcitxpajD03NGzJaV7udMZCyus2jTGxm+
	Fbtt3XGPVNvTLjySHJzMmfghexurKXML7BArXBIAjm7P6z4fjGNImPyXTa2TjoYHjQEbPE7sKhP
	DfkQ1t97uL5kLa8yEcnEubtpotrsrsFtVT3wM7l96WB3Ee5q9deeO+iL6FTk9QgMWpscRjsjDSa
	4Z98dXiPtFJqsH9ksCFbMdxZrbm9QdXLU8pCCG1EeIVbsAQvPfqHC52W5nTVpTfJUFGzwOAaR+V
	S3EZ+vXXDPPTe7DydNPVrJmpF+rMlH9iwnxoMEvQ4n4C2N2pF9L2LI+pihzPJmbY+qK1Q==
X-Received: by 2002:a05:600c:138b:b0:4bd:e32d:2d82 with SMTP id 5b1f17b1804b1-4bde32d2e4bmr136211355e9.32.1798291302476;
        Sat, 26 Dec 2026 05:21:42 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm399397625e9.4.2026.12.26.05.21.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 05:21:41 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	Sebastian Drazsky <sebastian@sebastiandrazsky.com>
Subject: [PATCH bpf-next v2 04/15] bpf: Find with the equations that a branch of >= is never taken
Date: Sat, 26 Dec 2026 14:21:15 +0100
Message-ID: <20261226132126.95296-5-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com>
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

If the equations know that r7 is 1 to 8 above r6, no run gets into the
branch of either of these jumps:

  if (r7 <= r6) ...
  if (r6 >= r7) ...

The verifier skips the first branch and follows the second one, so a
program with a bad access there is refused.

refine_diff() compares the difference of the two registers with a constant
0. For ">" and ">=" scalars_refine_cond_op() swaps its operands, so it
lowers the range of the 0 first. That range is empty then, and the range of
the difference is made from the minimum of an empty range. It can be one
number, and refine_diff() looks only at this range.

Look at both ranges. If the op holds for some values, neither of them is
empty.

This matters more with the patches behind it, because they use
refine_diff() for "if (p > data_end)", the usual form of that check.

No program is accepted by mistake today, so this is not for stable.

Signed-off-by: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
---
 kernel/bpf/equation.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
index c84ebcba94..037258e01b 100644
--- a/kernel/bpf/equation.c
+++ b/kernel/bpf/equation.c
@@ -943,7 +943,9 @@ static void refine_diff(struct bpf_verifier_env *env, struct bpf_verifier_state
 		bpf_eval_expr(env, st, &diff, &bounds);
 		scalar_set_const(&zero, 0);
 		scalars_refine_cond_op(&bounds, &zero, op, jmp32);
-		if (!scalar_intersect(&bounds, &bounds, 64)) {
+		/* never true: one of the two is empty, for ">" and ">=" it is @zero */
+		if (cnum64_is_empty(zero.r64) || cnum32_is_empty(zero.r32) ||
+		    !scalar_intersect(&bounds, &bounds, 64)) {
 			st->equations.infeasible = true;
 			return;
 		}
