Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327919;
	b=TrWy5OEe76sxFIIhKB0I35juk7Aojw1gbyMX84E4UpRSeO8JlUzJGPI7K9z6Ncb4nlba
	 pHS9K6303042kRJQ+pNQ9467W8Ehedg/LCVE2btwtZqQPZ6UfoNFRTfJtQthRWVPzaiQf
	 BjYsutOxjk8W0QjhGSJsqQapznVWjCRYL0rUU2AhCIpYw3L3J4EApiMbNk9pW4AAL2BhD
	 +7IZDpu/2zuMSGXmINfS5AnkFgGNI59ost3L5Qigpk6S4NCJtnxeCnZOMI0VU4htOfCED
	 R6z7musP8XZLJxDhDDjFND/DxWAb/Ac2sZVAqsFG6lE9CkbFEAEO2EO0LSecxKxGj6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x71R23Xr8H8+Z9+dK34S0g7MLPb78LCRSqHcMZJ4yUo=;
	b=Z+ctehvCDYmE5VV0jo9Dp7Bnrl+snnLApCjCpzbNqr3mPi/KlJSBIdeRr+kuZOBWLvgv
	 ySPNhGuHJ7w7mFWog895ccRKRPBWaOCNA/uhwqf6KzlWw+78YTJ9wHMshcAAEu3/9vWOD
	 DDwZoStHi+jOtgTxnU9s5bvToo0xNK7cWoBzQ0cpmi3d2Ir+yQxK4ww6qChdOpdX1lLw0
	 fncXTSBlZh/yrIjmP4CtZ25nSsQxvp8uI7gqT+sRzaTglvZ3jag0n7sMXBZfMI4ulC7O+
	 qwpMeuDx5fL5ZDh6tdtj44axBDAclm2zws27H5pJ99CRYd6InVdO2Jxg7SQZE9H3oWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmlECdHs;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5928C606A33A
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 19:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5928C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmlECdHs
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so124939a91.2
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 11:58:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796327919; x=1796932719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x71R23Xr8H8+Z9+dK34S0g7MLPb78LCRSqHcMZJ4yUo=;
        b=zmlECdHsRpRk4QFYQhx+uteRmWdX6XX4yctsgPdxuyi5eHC3nFjhZyZUdgWJFRvg1T
         PAJeRW1/uEuRISgu81AFFHbt/KpqZ/LeH1FX5KdQffFWaR0kJDEx+p0gAzbkCjPd0nyq
         MKRDPkrw0H3R46NmTF33yvFN69xy/kM97vAzduIvCSTCoKhdLIDoNuKbgnMA734eaUOP
         0nG36Dnx2AyL8t5Co09Qp+g6P+A3Tb7KGMM/4105/TOHBU+hvZLZYt67CWQa9wbDYEBi
         9oamCSuxcthE8U8G6oDFKPLTJbsbwCp2ujseFbhF39BLvD7oGIYHaZy0RCJUzTpnhenA
         1Dig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327919; x=1796932719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x71R23Xr8H8+Z9+dK34S0g7MLPb78LCRSqHcMZJ4yUo=;
        b=g1wMR503pBwa4OyTh16EiWoWi1UpXuwjuuer6B45VoMgLhMWCPvxKOO8Kn9zrUz1xM
         6AEyiuGYrAEr6zlhKnxAYxPg1EO+wCplDTG6dHOt/W7OnD/kLRjf6aU2e3T7oQSCU72y
         Qi9tUcxyO8IxpgG5KADGSfgJxJ5GBfG/WlVNcV/g8A1O4bpxSpg637O/LyS2vXIzLfcP
         f1tphWVTyak8iubuPnntBk7RvmJ4hl5SwheFu9fjFEWAKeMpjyORZbqecKT2r8uO2j7O
         UQ1X8a1Ee7aDBJ1mRVy1pCc3kA4sJU4QNQHSeaS2jODK+4VMey0+P0lywBG1DHKmSZdw
         I0tw==
X-Gm-Message-State: APuU4Z996r33sV3LcxQW2bvYf+Y4H3nrx1lTgw9gdyYCk5Ewvh4QLyH4
	269Fnf9p1cJNz0qIeWCRl4eGYvD2obKCpKdG2byQtmS5VbL66W2OEyrWRIxwjw==
X-Gm-Gg: AZFdTZcA09iSxULzc3Fu0gHeuo1tCCFJa96WRrfqcGnwtP5dwyz2uJOLtqiPM8wBIac
	OiGfd8cLXqiaIMLA8bKrL0hiXp1iM+HT0Oy7+3aKqnOb4S0FgQPNB0JueGX5LLojxREGbRaNzBK
	9/sewRJ8fjfCCXHjKUKoxS3KAeuRLxowcMQJFBJ7fLfThzoPDPkmKKaQ9Igj/k2bp2RdfD6yhcY
	554+nUe0ALqwO5JNLVcfrHIwN3KfVyf7G9MPv+yL2vLRDaXKonzdhcbJLU8ZJTcL+Mr5dshaROQ
	3zosxcDIBpME3EMSaaBMYnhszFzZs2Cij7fxiK6n1gMfZugY9Vd1TU1r9YckisjAiHMpeXVGnDG
	sLfgBFEGwRgBLEVjFle3JtnH5ENV2RebZerhGDJfG/O1LRjyNW1gHO8D+VSGHz8fcDyn4IhF1vG
	+OBVJ3FcaOVgFWlnFh7V+X3swGOK6UfVu67Z4fCFjWiGayMb1bHBHzKhMxW51ZDIowkGq3lwAQg
	qvjX2R/bp2pn7yoylnIP0EaVTGPmO65Pj/p4S2GvZcVwULVt9cqkx34j1IOPRgY1vT1TISOcdZa
	t4oDJ7sOLoza9H0seJppvTj0txjUWGovsnYvL35DqTVHUXtoJCVbgMDHqXaqbeVkgLvcjMk12My
	jAAjWuFlux39QDnaYg7cMG7ZVJwizOndaFpgXaqpUyCso5uAtorwEHhmHsD4dc5XV7clsHxD66A
	==
X-Received: by 2002:a17:90b:4e83:b0:3a8:32f2:f4a5 with SMTP id 98e67ed59e1d1-3b41c956a0cmr44230375a91.53.1796327918520;
        Thu, 03 Dec 2026 11:58:38 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.247])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f105b76sm228519775ad.50.2026.12.03.11.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:38 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 2/4] bpf: Let bpf_dynptr_from_mem() take memory that nothing invalidates
Date: Thu,  3 Dec 2026 19:58:21 +0000
Message-ID: <20261203195823.4058490-3-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203195823.4058490-1-alexei.starovoitov@gmail.com>
References: <20261203195823.4058490-1-alexei.starovoitov@gmail.com>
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

  __weak int parse(struct msg *m __arg_nonnull)
  {
          bpf_dynptr_from_mem(m, sizeof(*m), 0, &dptr);

The helper takes only map values, so it refuses 'm', also when the caller
passes a map value.

A dynptr gives the same access as the pointer. It must not outlive the
memory. Take mem that has no flags, no reference and no parent: no insn
invalidates such a pointer.

The next patch makes such mem of the values of two maps.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 include/uapi/linux/bpf.h       | 3 ++-
 kernel/bpf/verifier.c          | 5 ++++-
 tools/include/uapi/linux/bpf.h | 3 ++-
 3 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/include/uapi/linux/bpf.h b/include/uapi/linux/bpf.h
index 9f41c63f1831..4cc342c8163a 100644
--- a/include/uapi/linux/bpf.h
+++ b/include/uapi/linux/bpf.h
@@ -5870,7 +5870,8 @@ union bpf_attr {
  *	Description
  *		Get a dynptr to local memory *data*.
  *
- *		*data* must be a ptr to a map value.
+ *		*data* must be a ptr to a map value or a memory argument of
+ *		a global function.
  *		The maximum *size* supported is DYNPTR_MAX_SIZE.
  *		*flags* is currently unused.
  *	Return
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index d4598b6cd440..7cdd1ba36805 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -13914,7 +13914,10 @@ static int check_helper_call(struct bpf_verifier_env *env, struct bpf_insn *insn
 		}
 		break;
 	case BPF_FUNC_dynptr_from_mem:
-		if (regs[BPF_REG_1].type != PTR_TO_MAP_VALUE) {
+		/* no insn invalidates such memory while the dynptr is alive */
+		if (regs[BPF_REG_1].type != PTR_TO_MAP_VALUE &&
+		    (regs[BPF_REG_1].type != PTR_TO_MEM ||
+		     reg_lifetime_id(env, &regs[BPF_REG_1]))) {
 			verbose(env, "Unsupported reg type %s for bpf_dynptr_from_mem data\n",
 				reg_type_str(env, regs[BPF_REG_1].type));
 			return -EACCES;
diff --git a/tools/include/uapi/linux/bpf.h b/tools/include/uapi/linux/bpf.h
index 9f41c63f1831..4cc342c8163a 100644
--- a/tools/include/uapi/linux/bpf.h
+++ b/tools/include/uapi/linux/bpf.h
@@ -5870,7 +5870,8 @@ union bpf_attr {
  *	Description
  *		Get a dynptr to local memory *data*.
  *
- *		*data* must be a ptr to a map value.
+ *		*data* must be a ptr to a map value or a memory argument of
+ *		a global function.
  *		The maximum *size* supported is DYNPTR_MAX_SIZE.
  *		*flags* is currently unused.
  *	Return
-- 
2.55.0

