Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666473;
	b=pMB6eU6jDU77cUb5R+RJGZCu1/q8AsnlEwJ0x+QpW7Hk+KMgJEQTRi/L7Gck0R6dkRgx
	 ITy82y0qE3lhN3LwQ8vWV5eZSVdcgg1I5dktTy/+BY0ANC8w8wGsoUpEeiozcN5tSPPHd
	 ijoTROes6fuKaB1zLfB/un+vXFwPb7xDcCdE3zgtZLNB+VoSsa8Wx7+qjVZHbe3cV1q6z
	 LisN5IVHb7JmIiRfLPDvDVL59yFbtpFGeWDPva+WvO9e6Lc9E/ji0aagvABEeqBDpcxat
	 BNXa4i6Mj2imF3qDLKlkSvaYWNco61gXoUqjL94kPPzoln+DjPQR2a/8aRN6uMEGKuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0Z0Aw4si/UPMowfeFRPQffTPpaHfkSTgJgu91wz60Hc=;
	b=AJ7AC5LI4eKom9fln7cCNlU7Xr7DHSdBTpZRjQgd8Atgo7eFOtn6pxsujphVLNd8W972
	 6F5IndwL6lu+8vpxBoLupI+tuyAwBKNerAxESfV7il2XQjx0VMl8Lg6gns2NNEmoF+dFO
	 LAM4blogTwuh10tRjRsXFw970GMvf9/GfOgFFz3a4uETydtQpTe+o/SHMrTrclYBkpzzb
	 ccioEEib4Urh3v6OHj779KjRjAYw3CNBy+EwSMwHmfo8Y76EXAWNZx2dr6weKa4/EBHJF
	 v395AN4+mSGBAhWKvBV4ZOdAKgbBtgFdM8wsXNzeW7ePvAClaGh16+b2p49mwfkSl8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j99y+p8Q;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F036606A695
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 21:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F036606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j99y+p8Q
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94c649bfee7so572191085a.0
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 13:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798666471; x=1799271271; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Z0Aw4si/UPMowfeFRPQffTPpaHfkSTgJgu91wz60Hc=;
        b=j99y+p8QpdyNmczpKQNmXB5WIbAOw/aL8dc5kAXihavLE8vyAHZJ1ApyjPtxELDSsO
         icYVRQ7nW9QLl5akrOco27pdlUvaETy6keexItIGMEuAbgnai5AL0MjgmhDQ98S67VLd
         DEzCsHfejmDYU5rQIATy5FHtCe2fZIXEq9M6Rv5Wg4KhzCj7+B2qC7Tk+B0gtqVI/RWN
         JNPs3O3RygnHdcu9bEb+2Ol7o4Jz9C808aJ0r4qdmQFXeRejeaHVtNXQh5waIaJ68/qN
         UhzKoSvSin4iSKrLRtFgQjAFdjhgoGIB3JJ3pL8KilxBJtJCCLunTIeiz3EnZbdCyfr+
         ieGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798666471; x=1799271271;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Z0Aw4si/UPMowfeFRPQffTPpaHfkSTgJgu91wz60Hc=;
        b=V6ybUzuUoQzPFRJ31E6U18RcfK8XPR885YuxDayfUYqE2MlpGzt0hlekV3JDGF7lPf
         e5yDBYOt5gMeCUGPWTdGn4MxnIuq+/EOL0FyosoUobG3cxWWi314zaiFe47bSQ6Lc6Zd
         RHo8uOCudUgDg49PEbhCQBBuA2WRZknb8ye02PTF4YdiVciYyfqWjXZZREEBQ0hyVMd/
         Y6NNeYkTl9R30SSb0SnZPsTYJPuzlXnaEcHh0qa+m6D2veWfNNGbsWHgHLQbiQymHjrS
         ciq5mj+g5wE/lffjOvQu6DE8zVvi+c80bk8XiK8YuFFefj0FTe3Nt3Gf22MJWxA2lAm0
         2xnQ==
X-Forwarded-Encrypted: i=1; AL+hErHb7rD4woBMuNn2+zau7g5zyFKUVupswDDXi2fnyxVUEaikRmlw6CIdHNUK8KqrNGCdT6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfkigAo4W3fXZGNEG7sf3WHvnVUXTUvneeqbpEiPJZ0DM+BuCl
	oWGMFx/E/iut4hQ8yoWuC4cFj4uje1KpG9TqrE5kKOEPHYLZ/GmkMJms
X-Gm-Gg: AZFdTZeSAEmEwY5RirdpXJy4tQmCYGNgdvYlHfK/zgAJuwddfIlZ4MrlEuIsbxA2cNB
	tHXGiTImA3nLekO1dbDIdLBYTJRKhAP3p2xLwUEArQ1UCKiKYP4w6KdCu1bIWaTCIQpPtrahuJH
	302aOtB8nhaU43QdESzA4Y/F3cnEuGSXl7SxhACpT0AgBld0sDBTgYHzwYG/XAZMe0lj/PQQ65w
	aec5AJoaYTYyrh8B205NGzjbo4uBt6TKCak4iIskBv+PsLypRGaSvwbyE6MGST2pmJwiTFgTRr+
	6zFibJRLxxEYSkaltHluGDJRV1dC2LebUtCWMncLC22qyhPXWvl+6UpIrGHnaSXWgBtNqAMvhFH
	KBQNOVep96SACLcuW8lf3TK7V35Exo9eaCkJvlmXtD8pmmHk3+rluuanUTl4GNH59t2cwp1Rwez
	3w7mu18ZG2qCwYRyI7hf+DtNSn+QoUUo9m/8U5OZ3esXUItssCtKEXNXILKXkz7l2+YcCXpxr5X
	3+KNF+iDKID8GX+wuXmfxYklU/OOKjYb0xV5dHQKnjIb6JF0DU1AOqMjHGy7+w1n+4nGQPynthN
	0e3e4+DtoO3kn1y3fkqj6RiXpGk4Jrl+Gt7X+DYr5rv003Ro+Fhrww==
X-Received: by 2002:a05:620a:4005:b0:964:a9b0:16bd with SMTP id af79cd13be357-964a9b016cdmr1981651185a.59.1798666471543;
        Wed, 30 Dec 2026 13:34:31 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952f9580240sm2581754985a.40.2026.12.30.13.34.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:34:31 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Wed, 30 Dec 2026 16:34:15 -0500
Subject: [PATCH bpf 1/3] bpf: Unclone the skb for the crypto kfuncs
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-bpf_crypto_kfunc_skb_unclone_20261229-v1-1-cf9b6eb8bce1@gmail.com>
References: <20261230-bpf_crypto_kfunc_skb_unclone_20261229-v1-0-cf9b6eb8bce1@gmail.com>
In-Reply-To: <20261230-bpf_crypto_kfunc_skb_unclone_20261229-v1-0-cf9b6eb8bce1@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@kernel.org>, 
 Vadim Fedorenko <vadim.fedorenko@linux.dev>, Tejun Heo <tj@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 Song Liu <song@kernel.org>
Cc: John Fastabend <john.fastabend@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Nicholas Dudar <main.kalliope@gmail.com>
X-Mailer: b4 0.16.0

bpf_crypto_encrypt() and bpf_crypto_decrypt() write the output to their
destination dynptr and, for CBC, the next IV to their IV dynptr. They get
the pointer from __bpf_dynptr_data_rw(), which for the linear part of an
skb points into its head. The skb has to be uncloned first, see
bpf_unclone_prologue(). The verifier asks for that when a kfunc in
dynptr_write_kfuncs writes to an skb, but not for these two.

A tc program whose only packet write is one of the crypto kfuncs gets no
prologue and changes the data of all the clones of the skb. A packet
socket, whose clone is taken before tc ingress runs, reads the cipher
output and not the bytes that arrived.

Treat a crypto kfunc that writes to an skb like a direct write. These
kfuncs never go through bpf_dynptr_write(), so the head is not
reallocated and packet pointers stay valid.

The issue was identified during an AI-assisted code review.

Tested in QEMU with a tc ingress program whose only packet write is
bpf_crypto_encrypt() and a packet socket on the same interface. Without
this patch the packet socket reads the AES output; with it, the bytes that
were sent. A program that encrypts to a map value gets no prologue, as
before.

Fixes: 3e1c6f35409f ("bpf: make common crypto API for TC/XDP programs")
Signed-off-by: Nicholas Dudar <main.kalliope@gmail.com>
---
 kernel/bpf/verifier.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 03817f2f7ab4..a0079f8cda6f 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -9566,6 +9566,7 @@ static bool is_bpf_cast_to_kern_ctx_kfunc(const struct bpf_call_arg_meta *meta);
 static bool is_bpf_dynptr_clone_kfunc(const struct bpf_call_arg_meta *meta);
 static bool is_bpf_iter_css_task_new_kfunc(const struct bpf_call_arg_meta *meta);
 static bool is_kfunc_dynptr_write(struct bpf_call_arg_meta *meta);
+static bool is_kfunc_dynptr_data_rw_arg(struct bpf_call_arg_meta *meta, u32 arg);
 static bool is_bpf_obj_drop_kfunc(u32 func_id);
 static bool is_bpf_percpu_obj_drop_kfunc(u32 func_id);
 static bool is_bpf_rbtree_add_kfunc(u32 func_id);
@@ -10642,6 +10643,14 @@ static int check_func_arg(struct bpf_verifier_env *env, u32 arg, u32 slot, u32 p
 			return err;
 		if (!arg && is_kfunc_dynptr_write(meta))
 			meta->dynptr_write_type = meta->dynptr.type;
+		/*
+		 * The kfunc writes to the head of the skb where it is, and
+		 * all clones of the skb share the head. Like a direct write
+		 * that takes bpf_unclone_prologue().
+		 */
+		if (is_kfunc_dynptr_data_rw_arg(meta, arg) &&
+		    dynptr_write_changes_pkt_data(meta->dynptr.type))
+			may_access_direct_pkt_data(env, NULL, BPF_WRITE);
 		break;
 	}
 	case ARG_PTR_TO_ITER:
@@ -15132,6 +15141,24 @@ static bool is_kfunc_dynptr_write(struct bpf_call_arg_meta *meta)
 	       btf_id_set_contains(&dynptr_write_kfuncs, meta->func_id);
 }
 
+/*
+ * These get a pointer from __bpf_dynptr_data_rw() and write to it: the output
+ * goes to what their third argument, a dynptr, points to, and the next IV to
+ * what their fourth points to. The head of an skb stays where it is.
+ */
+BTF_SET_START(dynptr_data_rw_kfuncs)
+#ifdef CONFIG_BPF_CRYPTO
+BTF_ID(func, bpf_crypto_decrypt)
+BTF_ID(func, bpf_crypto_encrypt)
+#endif
+BTF_SET_END(dynptr_data_rw_kfuncs)
+
+static bool is_kfunc_dynptr_data_rw_arg(struct bpf_call_arg_meta *meta, u32 arg)
+{
+	return (arg == 2 || arg == 3) && meta->btf == btf_vmlinux &&
+	       btf_id_set_contains(&dynptr_data_rw_kfuncs, meta->func_id);
+}
+
 /*
  * A write through the dynptr of an skb may reallocate its head. Before the
  * arguments are checked nobody knows what kind of dynptr it is.

-- 
2.53.0

