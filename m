Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798780547;
	b=q01Bkca2yTdIeqZU/Iwi0gWxXsgF6ByxeqXTXZ3PWrSk0f22L8c6wCB65TjTM9GFF+jZ
	 DCE1/IallmRu1iJTEL4K1DJxoKGcNXwN+/eIPGxOeuWSy3yxUbgo/FmrcZ/Xlsif0T5yS
	 7045TMZeoa6ln/AdvrfvRpAXpqhMmfo06jYZqRbUvlG7S66NbwZcg+0onxoRUL2XG5aCS
	 ijtiM9ANSrW+CkZqk5SNqH4aRIcLCExD4SKkiMB6BgCTF7oEhmegn8TBLMN2CK8XDRbmW
	 HwmQdWNhShXq2SBrBSErkRLeZkF8AQuHfhCjr/wSui9oFJAGXI9UipbQ55Y9jhhjtVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798780547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Jnvpan6as0NVRSQKoMpaU8pS6929BsUlhEHn2IbP6MY=;
	b=XEr+Cv//w2P6fk55wVevA9LlXnku68vR3BcEI1ovdFtNCAqSQqQ1PVofJ+5ojemORjbh
	 SrfnsXnxpzt1sdhXezG0yo8TLYYR92wXRFrrX3Uhf/3bCcdrAVhwRxR7aC1c2MPx6fOTu
	 UYf+2xaUf4J0E4fhWdDlF+ZoFEanu2FcuQMMmbmCg2MBVp7sCVC/GQyJhlERCiBMYG93E
	 y7NLPorXpAYOSmWkT+NKxf0TINxc4nSfnfkPBczqRlMOG4VzGULxZHP6+QiT1liacDQ44
	 n0vcYc/S1bEbkMgtK2qGXw04AX+AhvQhuV5mb7g6SdTCn3/X2PAmZYv7rQVeKNoxnNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYKN4UXz;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83F52606A31F
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 05:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83F52606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cYKN4UXz
Received: by mail-pj2-f6.google.com with SMTP id 98e67ed59e1d1-3bca6f0fc00so1668329a91.0
        for <bpf@vger.kernel.org>; Thu, 31 Dec 2026 21:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798780547; x=1799385347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jnvpan6as0NVRSQKoMpaU8pS6929BsUlhEHn2IbP6MY=;
        b=cYKN4UXz4iNc7z6QBon3NQ+WbmfLeTLjwQj7o9T1vN54kw6iEEv51HXFYaXk2QLlCg
         gHJbxecWpRsi8WQXuYvJtkQpd5R9345GvoTMIYAESOrw1Qy/WtV1FFg/J0/0VnNAigBa
         ZQnBnj6T71RBEZLenRJHsWIMXo5Pkwt7RhOnJ+v/qvwHMHx1SEXv7stcO2L+mLawprwk
         G8Da19jWmZoCSoPPAAdZwsZgYtaX286vpr1LBUdsghZ+U33lM8sPg291SARSIZgNXHM6
         1auWHp7fqwjoajqDlCydsw0bqg9Zn9ZN4t3MIN5AmhjBwEJozOE22CMoc8MfVsN649gT
         IFpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798780547; x=1799385347;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jnvpan6as0NVRSQKoMpaU8pS6929BsUlhEHn2IbP6MY=;
        b=pB9fnBxra6pmCFTKurvadl9wvOSCng9SAMlCdGvlW6gEHS6Dv/rcJAWjcp66mqN+Az
         hhfIGBo0/QRuvEtbj7+V89rk8Cm431AqU/WaLcg/YSENnhB6Ibjdet8PZiHqM6T1jCsB
         uhz3EFvN9FyD8FRksUGipNHiIFzi3d7HtC808XpX1PWlvgIpIXy1IzoOPIK6vdrD8fce
         CJdbmYMIIN8t27ymjNXllUWZARi0M90lDrdemaGJUtcBJMeaNPM1hyzA5+Tzatk0usEy
         JVkz2BRZd5GQM8zYS6CMOP+NsSXh2puqXZmu7MJ9JPhX4YJ8EhE/43N/D3xTtu4wlzFS
         hcpQ==
X-Gm-Message-State: AB4q+uHmBSdQIzI8Hh/phlvxNdhLBEYbd/Rt0zRnfhkI2rKXhF0LOr+J
	y9Mfbw67LoGcvYNaxPReuqXtSWD8El3D5/27HETJkBSiza20s6O3qrWg0gS6XQXaZF5ubw==
X-Gm-Gg: AZFdTZdtNX5St0m7NMgt1O7c1GFx9Y2JzzJZFCFcLm0KU+Xve0QiUu2gS1Rm9+/H1LV
	y6N7XegrhwdZRWTYE7JZ0JvQHRgXUhZPYaCsOtYc5H18dwDcX/+8d1YntmeZ9Sw7+7YG3wbqBOh
	Ab0Y1lPg4RELgP5hqmD3JInTf2aBwb/gBofHnwevQtaP4w7HrQHuCGcpxQYO1xtJ0OjbXnpKNZ7
	1xda5A5lbioquIGohZtKet9p8zrbyfY69YHPOcG5n/ivEurrBPgLfCukRrejDB+zCmAkjzwxfzz
	WlHZ4un8o/yw4y8BbVx5+xGwuSQQxkVjeauFmDZW9BeF9zIRhbmnmRJ7iRMpvnhnrrCXZr/sC4Q
	i8RLy1X4lvNF8W6PV+PxubWDEXKNMBfJricFnW3X73t8dMpJVjIKraA29IsytYFy6xGjDNaA1IK
	AhKegtOoARxWJyy/sWHmazMZWYDTuhbhlCtL3Ia0+ONyemRqYvNZ9AWaCcEIQSk0wErPZWA8pnD
	Wj+Q+BWaoLDbUYnTItmInAuVX4LPnSLtJAGUbaj6IcZQCpi9dwR3AIcDTsvR63YjDsvQ8TlcWTR
	lEDCsHSwidRPXa2o5YzEFB58nMlZ9xjafJ9Pd5Mee4HiqchXD2DpE7QCnZA=
X-Received: by 2002:a17:90a:38a5:b0:3bb:c083:e817 with SMTP id 98e67ed59e1d1-3bbc083eae3mr17899778a91.50.1798780546724;
        Thu, 31 Dec 2026 21:15:46 -0800 (PST)
Received: from VM-0-12-ubuntu.. ([111.231.166.127])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm19766673a91.1.2026.12.31.21.15.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:15:46 -0800 (PST)
From: JT Wang <ewilde1311@gmail.com>
To: bpf@vger.kernel.org
Cc: JT Wang <skyman-wftw@hotmail.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Subject: [PATCH bpf 1/2] bpf: Fix stack liveness instance lookup across call depths
Date: Fri,  1 Jan 2027 13:15:39 +0800
Message-ID: <20270101051540.3670223-1-ewilde1311@gmail.com>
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

From: JT Wang <skyman-wftw@hotmail.com>

lookup_instance() searches for a func_instance by callsite, starting
at the frame number and working down to depth 0. Static depth can be
lower than the frame number, so it can pick an instance that was
created for another call chain:

  main -> X2 -> A -> B    X2 gets a pointer to main's stack,
                          B has depth 3
  main -> X  -> A -> B    X gets a nullable map value and is analyzed
                          at depth 0, B has depth 2

The verifier checks X inline, see arg_needs_caller(), so B is at
frame 3 in both chains. In the second one lookup_instance() finds the
depth 3 instance, which does not account for the read from X's stack.
The live slot is poisoned and a valid program is rejected:

  reading from stack off -8+0 size 8, slot poisoned by dead code elimination

Use the depth of the parent's instance plus one, matching
call_instance(). If that fails, fall back to the subprog's depth 0
instance. If there is none, the slots are treated as live.

I reproduced the rejection on v7.4 and on the current tree. With this
patch the selftest from the next patch passes, and veristat shows no
change in verdicts or instruction counts for 854 selftest programs,
with and without CAP_PERFMON.

This patch and its commit message were prepared and tested with AI
assistance; I reviewed the code change, commit message, and test results.

Fixes: 6762e3a0bce5 ("bpf: simplify liveness to use (callsite, depth) keyed func_instances")
Signed-off-by: JT Wang <skyman-wftw@hotmail.com>
---
This is not a security issue: loading such a program needs CAP_BPF, and
the bug only rejects valid programs. I first sent it to
security@kernel.org by mistake and am following up here as I told Greg.

 kernel/bpf/liveness.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/kernel/bpf/liveness.c b/kernel/bpf/liveness.c
index 948f19eef..3661a4ec4 100644
--- a/kernel/bpf/liveness.c
+++ b/kernel/bpf/liveness.c
@@ -127,21 +127,19 @@ static struct func_instance *call_instance(struct bpf_verifier_env *env,
 
 static struct func_instance *lookup_instance(struct bpf_verifier_env *env,
 					     struct bpf_verifier_state *st,
-					     u32 frameno)
+					     u32 frameno,
+					     struct func_instance *parent)
 {
-	u32 callsite, subprog_start;
+	u32 subprog_start = env->subprog_info[st->frame[frameno]->subprogno].start;
 	struct func_instance *f;
-	u32 key, depth;
 
-	subprog_start = env->subprog_info[st->frame[frameno]->subprogno].start;
-	callsite = frameno > 0 ? st->frame[frameno]->callsite : subprog_start;
-
-	for (depth = frameno; ; depth--) {
-		key = depth > 0 ? callsite : subprog_start;
-		f = find_instance(env, key, depth);
-		if (f || depth == 0)
+	if (frameno > 0 && parent) {
+		f = find_instance(env, st->frame[frameno]->callsite,
+				  parent->depth + 1);
+		if (f)
 			return f;
 	}
+	return find_instance(env, subprog_start, 0);
 }
 
 int bpf_stack_liveness_init(struct bpf_verifier_env *env)
@@ -500,7 +498,9 @@ int bpf_live_stack_query_init(struct bpf_verifier_env *env, struct bpf_verifier_
 
 	memset(q, 0, sizeof(*q));
 	for (frame = 0; frame <= st->curframe; frame++) {
-		instance = lookup_instance(env, st, frame);
+		struct func_instance *parent = frame > 0 ? q->instances[frame - 1] : NULL;
+
+		instance = lookup_instance(env, st, frame, parent);
 		if (IS_ERR_OR_NULL(instance))
 			q->instances[frame] = NULL;
 		else
-- 
2.53.0

