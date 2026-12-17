Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527257;
	b=B+t+2L/CgpFyxgNjribx3afOIAcGwfBO0qgXriCcPMThidFN/v/Rfy+5F/tL7Bj5eBVf
	 tjO/i5Ye2V0a7bgB276ge06PFfHsUEzLb95lO3aq0Id5MYOvLEmIac+H8NskY5VbEQHu2
	 TzswTgOLqR5AWENeac+J74xvqPXX1FGbiAuzy2aqRVI/r5kYFbteDLNLQQ+uHU/CGyZy5
	 UqJ+AwMdmU1bECjESJx4YEFVgU8rMHHp/KpyZSFTNHHu4X+EUWROmcpeJXmLDDRxEXE1E
	 BhNAj6qP+/e3aPIbAO3MAHcA8gOuOsImsWZhtE/kZbpTZXHocWYsIOqu+MQPeFrUisQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=liWvx5UWyFLKIbtCE+NftJJZ5LlyVfZMgEgkMa5wFLM=;
	b=d3Ns0ayz84iAl5rG0KPW8KdRWNhZQ1zX+6Hr2dlzWySqp0WBI0aQ+EmIrPmA9uq4PIRh
	 9Fm8SVUnV7txDMrlTGB4cLz+9Rv5I4Oga2CtW82TacQtnehurk3+l6mV6IDptwF4rS/N8
	 uxKrBCBdE1TXGoWfPmzvNeW6tSGF+/7XZ675wdGTFcQe3Nc3LTVfaXSBl+bdvcpLaa5Tj
	 dZ/d/bpo7DydkK4XuEKKyoUQAYMJOsuxt1HIuXau2FiYAiSektgRL8Mef4exNdpor6tKN
	 fBn3dz3PJhjuvqC41KniNdJwLcoxyWaE2PtT/x7EQ/ghSBdZeSx70hG/HTILR4V+Xbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q/saeOqe";
	arc=none smtp.remote-ip=74.125.230.138
Received: from mail-qv2-f10.google.com (mail-qv2-f10.google.com [74.125.230.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB10606A69C
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB10606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q/saeOqe
Received: by mail-qv2-f10.google.com with SMTP id 6a1803df08f44-923d722fcbcso4105896d6.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527256; x=1798132056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=liWvx5UWyFLKIbtCE+NftJJZ5LlyVfZMgEgkMa5wFLM=;
        b=Q/saeOqe5Htf4/QJOQLs17yxT/n4D46CkrqOtsVdyPA7N1+3RxpMOmFrZyvJdMirpu
         imgR5R3dL+hMtWjf+1zahajTv0zreBz3cy1azV+hewBHFfPHB21MSdk2e12bevdez0pA
         EH5o7y3wEMKNJTXadZXfe8quJsi1FlwWYe/g+pHtvdd4jRKNFKVwFOYWp+aqOVSWMvYe
         xFX7i29YdkqhIMslRZ4TpFlgvIDupNJ15MgvHgb7dANwk6E6Z5wxhMFn1BDrCsiEzg2G
         J4Ca8IsUOnYeixQo6OTW/t2oe8oAAG6lXjgd+lcR3H+pR0iOfoKbul6OOajBjwqMYhd2
         aR3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527256; x=1798132056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=liWvx5UWyFLKIbtCE+NftJJZ5LlyVfZMgEgkMa5wFLM=;
        b=iBak295Lz8s+ia0f/BEqONptYtJPE98/awu9LIr3Jzztx5xSsU6dtqMLYxYDIcm8ys
         L341Y2WXhpeIX0tobyQT3mjo+GyJ7s3KXUz1SSEyJxTRPeBVb094bsuFuhxKPc3cm95J
         wDGNyT6amomtoQrKFQXBsOrP4nFJqBp3lerRp4E1wYWZBmfUhHMN86ckznPYxyy8qKFa
         ykMh53iUx4BAIJ/eH360NDxcrU/ScUtRd6d8V7HuuE7ieHb+BnWAUScXlnelhPLXdZ8y
         1E4wn1/5yOqNLCYeD7lz/8dR6QgTJWOlpeFRPCDqhiH7v5WUTPsqYRUhnmirimVwIfWp
         5alg==
X-Gm-Message-State: AB4q+uEY+XuTxngEOyVW+P6emHJgM/F2GN0tKhP8XeWh4unsoU+TU6RQ
	6ieAZxQTAojQQIYaldMfACuEpVOcKM9J/g5pEpNJQIl5jBR/7zk+SMahKR3+bK1lwWY=
X-Gm-Gg: AZFdTZdvkCl7JjkNqP+yza5xZROABOF/ePudka5AkZT45l9EHamqMAowLLUeoXDFTeN
	up1NGNY+q7Zk5Kb8QnR3EOyz11JUVEMnqun9p7IdZ8i5TVwBu9wutd06LprTMdu4QLSXMP/4OII
	e4Xu+CzKW8Q3UXMuwm3OZncVBqvpCo64kkpTyFngGjblyLUeOObBnSnuPa4Izoa7v9aaAAw0koW
	DsEPyrFQu0eFOZODIx5P4zse+l6T0dSFE3rQG7y4+vbXoJhdMPSil4W+wNssTwWe4Fu4RWkMNdz
	1A/YTar3oq/FkXV4cvK7yeYqZOl8qdieKZsjtLk6omUgPBeCvgJ1QXQTmAloD9pz0vyTRJQ+yyj
	Gg92vMwgEySVySfkiKU+ULR7F9tLDAbA7OeYIS2jiIaESPg+5Vcjp85X9nzlGXpF8zI3XrBKAp/
	hBcZq3fycJeeJ6+4vztIAgmERnjv3t+Tgen4IktN46ewlcK6n8AJk1Uv8+ObHTlQSbrJXUQS1ji
	sxzqz2cA0K4J2HC5Cq8bQzngIi9jPd519NHfbB2uLAOhJp7gwAiqX14KRQ2bcL8sTFoiI8mO0+6
	0qENe5jzYg+OJW0FHAPOFj85Dw8pP+RtfN6u9z9B9LLFUIm7UK/zm9I+kpCTSjubvEdl2+QHxfd
	LKNh5A2Vihe5w8AGrlJZNPDaatn3r2A6B10YKjOrtU6xAzAMVWhkuBBdQXynvOXRk6aqqlI2sr/
	R8Suo=
X-Received: by 2002:a05:6214:246d:b0:924:41b6:b323 with SMTP id 6a1803df08f44-924533a2123mr48963706d6.56.1797527255900;
        Thu, 17 Dec 2026 09:07:35 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5e::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bea5bsm47858916d6.4.2026.12.17.09.07.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:35 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 31/36] bpf: Share the callback setup of timers, workqueues and task work
Date: Thu, 17 Dec 2026 18:06:33 +0100
Message-ID: <40aaf0e08380f33098945b1af840a68c12fa84c5.1797527076.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1797527075.git.memxor@gmail.com>
References: <cover.1797527075.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3214; h=from:subject:message-id; bh=OgO0NHNyCJUmn+4Z38D+cbCcY3+GuavnSL6QIfQxijs=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVtFTMPG24fhj+qk6CqP1cu+qXFFvUpWtLAzq/seeYH5Rp7m QaaOUhYGMS4GWTFFlpL/+5iMT1T+DrRdxg0zh5UJZAgDF6cATKR3O8M/pe1xR632Ti3kYy90T3ubVj j93jquDxW3Jsu0ymwwPHKIg5Fh21kbvllW886/T3gRO4+9uXeV+qxHEprqVVva7xStLd3GBQA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

set_timer_callback_state(), which is used for timers and workqueues,
and set_task_work_schedule_callback_state() set up the same three
callback arguments: the map, the key and the value that hold the field.
Move that into set_async_callback_regs(), so that the callback of a
field in a typed arena object can get other arguments in one place.

The task work callback now takes the map from the pointer to the field
instead of from the map argument. process_map_ptr_arg() has already
checked that both name the same map, so this changes nothing.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/verifier.c | 36 ++++++++++++++++++------------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 822946d7596f..6dfade81d2d0 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -13175,20 +13175,28 @@ static int set_loop_callback_state(struct bpf_verifier_env *env,
 	return 0;
 }
 
+/*
+ * An async callback gets (map, key, value): those of the map value that holds
+ * the timer, workqueue or task work.
+ */
+static void set_async_callback_regs(struct bpf_verifier_env *env, struct bpf_func_state *callee,
+				    const struct bpf_reg_state *field)
+{
+	struct bpf_reg_state *regs = callee->regs;
+
+	mark_map_callback_reg(&regs[BPF_REG_1], field, CONST_PTR_TO_MAP);
+	mark_map_callback_reg(&regs[BPF_REG_2], field, PTR_TO_MAP_KEY);
+	mark_map_callback_reg(&regs[BPF_REG_3], field, PTR_TO_MAP_VALUE);
+	regs[BPF_REG_3].id = bpf_new_id(env);
+	callee->in_async_callback_fn = true;
+}
+
 static int set_timer_callback_state(struct bpf_verifier_env *env,
 				    struct bpf_func_state *caller,
 				    struct bpf_func_state *callee,
 				    int insn_idx)
 {
-	/* bpf_timer_set_callback(struct bpf_timer *timer, void *callback_fn);
-	 * callback_fn(struct bpf_map *map, void *key, void *value);
-	 */
-	mark_map_callback_reg(&callee->regs[BPF_REG_1], &caller->regs[BPF_REG_1], CONST_PTR_TO_MAP);
-	mark_map_callback_reg(&callee->regs[BPF_REG_2], &caller->regs[BPF_REG_1], PTR_TO_MAP_KEY);
-	mark_map_callback_reg(&callee->regs[BPF_REG_3], &caller->regs[BPF_REG_1], PTR_TO_MAP_VALUE);
-	callee->regs[BPF_REG_3].id = bpf_new_id(env);
-
-	callee->in_async_callback_fn = true;
+	set_async_callback_regs(env, callee, &caller->regs[BPF_REG_1]);
 	return 0;
 }
 
@@ -13271,15 +13279,7 @@ static int set_task_work_schedule_callback_state(struct bpf_verifier_env *env,
 						 struct bpf_func_state *callee,
 						 int insn_idx)
 {
-	/*
-	 * callback_fn(struct bpf_map *map, void *key, void *value);
-	 */
-	mark_map_callback_reg(&callee->regs[BPF_REG_1], &caller->regs[BPF_REG_3], CONST_PTR_TO_MAP);
-	mark_map_callback_reg(&callee->regs[BPF_REG_2], &caller->regs[BPF_REG_3], PTR_TO_MAP_KEY);
-	mark_map_callback_reg(&callee->regs[BPF_REG_3], &caller->regs[BPF_REG_3], PTR_TO_MAP_VALUE);
-	callee->regs[BPF_REG_3].id = bpf_new_id(env);
-
-	callee->in_async_callback_fn = true;
+	set_async_callback_regs(env, callee, &caller->regs[BPF_REG_2]);
 	callee->callback_ret_range = retval_range(S32_MIN, S32_MAX);
 	return 0;
 }
-- 
2.53.1-Meta

