Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992505;
	b=utyPCKUD7Vf6d4GNhk1UT5wPFRw3TTzQwcERqSnEkUueO3FtXIT4TovKTsF6lXis9sGS
	 D/8kT4+SMTCsYN1TS6wSW04eVPgsi1hYUrWSJ+9UegS2xE3o6QjUx+vcPxNKcPCRUhGif
	 GZ+IJd68G41+DLqtsAu2rUe8EXgipgZhic+3pE2ISGMMxnJw9kfuaTAR3f1qOEihwmNez
	 sVnYruwSMMoyzaeGufNqQw86ye3sq+11d3JCgWOPDZaegLmayVtTnEDOW2TfDBvyzo+oo
	 qJ6M/G+ugMI1hnwH7Hy0Op3K6iBrynpWce7PF5eqtjL7Lvm4/rnoF5MDmioQc/k1h4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TdWJIMJU7aYuAN4j1v8q9OvtXD3P+bolRCZyQsJFR3c=;
	b=wJUwJhYIM7fWo/egv0wGtTgmtvextr2cb20ANAsnkis9z0bxoryNOsVjcJ92GBsABviu
	 IPl/yOY6VDZPQi6H0hYUVevKCWb4JLtLYywnkR2kyE+iZ/4lLMIpKA8mn9Mls4bfeJHmp
	 evjeSBbIS5xLodPkm/+BF6FY6arcLqr9CEmSp2t26FzdW41bxJ8XcacTmL1DIabebZKi1
	 YhNxSkGlh706bcCPnBq2vclw8/ZJg5hiF7A0ggk2ZU1l+zxqq54nTfYcRGjEBofT4xpH1
	 YKZxv8CTMN1Kk9gIwg7ehMnVMu26GDZaF9Mch8bZeg1uqTkS/rjZVmvghLY5umkCwfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=K6Zf6+Om;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4463F606A6A3
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4463F606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=K6Zf6+Om
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2275e4a0so7069605e9.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992504; x=1797597304; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TdWJIMJU7aYuAN4j1v8q9OvtXD3P+bolRCZyQsJFR3c=;
        b=K6Zf6+OmYp+ployeQ3tKPqN5ElKdSmqCRuhyf03CDk5ft5Ua9R7WVGAlsz4sedus5p
         RtqZtrHjLQfzc1G9JTjL9KDv22doNzCIbKsPbdO4w9Un1GwpCwa/6judXp+w0MxO2aSk
         SslObfPjQd3nQgraO3HIDxwGyeeTpd3qnZIj0znsGLQFdBpCpw4JRQvAZOAxuInYLySz
         yUJ45hZUVS1ytpXsxX5hSk66jO6KyErnK2d6USwzz6pyh1Hf+GCvxUFX+n+iwE49IzYw
         q0ZKdPpNkH1rhSqYO0LWeMFWW4lSGYFlTfz4ySE6YwusRTdALn7Sz0c9xIpyBtWErvFK
         wpdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992504; x=1797597304;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TdWJIMJU7aYuAN4j1v8q9OvtXD3P+bolRCZyQsJFR3c=;
        b=gaELNr/2EecrqtNvoEOWH/ufzhByAn7o1UvilPOTS2J3QUiTQE4EsahK6qjZNGV44Y
         KKNfJ0NKYQo0zPvTsPONtSOHGDttOlkiYwGZIqpAW4mNH5mGXkJHObjG85g8o50tffu0
         hO7PMX5q3UWRkUVVhpGvI3UnJkPmHLGQcgrg9BvcUmNpiy/t89MZEgyZPewDENUr9Fhq
         c1y4aq1aWFLeBPa7oeInvi7J6ycWaZ5k4UzuUQ2mR0DY0REnhLkdftb1XUc/Ei4NE69w
         n/reOCi+oHFVdwwikzrNchPAnxnJzegioa+AN3tyGdPiTrvU1ViT/df116WtjzB1W/U/
         dRaw==
X-Gm-Message-State: APuU4Z+YjHFikoWjyFsaLYOi7DzB2wIAezjG5Fi6+mfjIUJKURKR4H9u
	bTVZqTvPh9CUc3giQZKrNP4L2P0Oy8zR5bjLo5+iidbpp4wQPAIdzq5Bkj/bTnGtRVLatSnDGWT
	LivHRzVM=
X-Gm-Gg: AZFdTZcImwtbVfVPr2CAv9kFf9lBKuOsNkjRd1R5mzaRbEVc+BMpJzZ02kHsp5C57ay
	9wvl5wjt2+KhCOfc85oVus2zJYnQCdzCSqdNrBjM7htOtJPPhVW+2BlT9fefTzCfboIjbk+WpIv
	0SzeQ5lEQZKcbXP1hCnk0bMCy0A3jptilXBrLhPJFuEiwuphO+af5l2nhiBnxdcBtPWZwoy7ZH0
	+TaQjCjziO4FI4EFSqwExLM57wZ3ludNflOcBS6zDo3hdHOz7Qi73juctbQPN4XNBkxpXOFkSUc
	5Tf72MnVcJ6SHxjMbLdmtTUvMz9QX5G/5cLiibXN3geNJVdWDDmdDdkwK97diJeFpumnLue9r/q
	W55oQjJDxSOaGyKx3Y7dSG9WTA/Af0C394UAHDBa/WeMLC89t9vVcm1PuKAG6qXFJ7j5JySnvGR
	hSVR7JmT7rqvVdWIz3SLOFeya5oJJ+25D82wjD6fSddXPV2RLiswPdRTC0fUEYu0vU2lj28oWyt
	zw7RsByZt3Gy0bC6vvZgNIWc0K0T1KC/08eXxeLddHOka/+vapmZxRBai/nUUBo080rbIhzPdYD
	ZengqmtjmpNdIHzZRdFV9+uHNcYDiQviLZOnODRPzpJB9PJWHjE=
X-Received: by 2002:a05:600c:19d2:b0:4a1:777b:8a12 with SMTP id 5b1f17b1804b1-4bc27a0831cmr48493185e9.14.1796992503672;
        Fri, 11 Dec 2026 04:35:03 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc2a70df31sm66654555e9.2.2026.12.11.04.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:35:03 -0800 (PST)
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
Subject: [PATCH bpf-next 04/15] bpf: let JITs report support for direct program calls
Date: Fri, 11 Dec 2026 14:30:33 +0200
Message-ID: <20261211123044.4037985-5-razor@blackwall.org>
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

Add bpf_jit_supports_prog_calls() so generic code can check whether the
JIT can emit a BPF_CALL to another JITed program's entry point with the
regular calling convention. Enable it on x86-64.

The default is false. An architecture opts in after checking that its
JIT lowers such a call to a direct call of the program entry with the
native calling convention; otherwise callers keep running the members
themselves.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
 arch/x86/net/bpf_jit_comp.c | 5 +++++
 include/linux/filter.h      | 1 +
 kernel/bpf/core.c           | 5 +++++
 3 files changed, 11 insertions(+)

diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index 85bae9e98c2c..05b953e5e6c9 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -5948,3 +5948,8 @@ bool bpf_jit_supports_fsession(void)
 {
 	return true;
 }
+
+bool bpf_jit_supports_prog_calls(void)
+{
+	return true;
+}
diff --git a/include/linux/filter.h b/include/linux/filter.h
index c70b9f540080..f17bc3fb8f09 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1543,6 +1543,7 @@ bool bpf_jit_supports_large_stack(void);
 bool bpf_jit_supports_timed_may_goto(void);
 bool bpf_jit_supports_may_goto_insn(void);
 bool bpf_jit_supports_fsession(void);
+bool bpf_jit_supports_prog_calls(void);
 
 /*
  * Whether a recursion in @prog can be limited at run time:
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 29a5dc200028..65a250179e0e 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -4059,6 +4059,11 @@ bool __weak bpf_jit_supports_fsession(void)
 	return false;
 }
 
+bool __weak bpf_jit_supports_prog_calls(void)
+{
+	return false;
+}
+
 u64 __weak bpf_arch_uaddress_limit(void)
 {
 #if defined(CONFIG_64BIT) && defined(CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE)
-- 
2.47.3

