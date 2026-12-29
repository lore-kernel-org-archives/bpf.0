Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798578930;
	b=1gT27uyix4qtX8qO80Wl/7OPEUyOB9cF9Y6mdj76Jv0BX84aT3hP1Tx1t++MlaQjgG5S
	 aW9JFZdxmIeg08RccpAQm0BrUc7PTWisBSEK0Tcwc6+0GiaQU9eMgm//QTUld7YiJGtUS
	 CORuXdc6AIY1rOtnEp7c6luPec0g+FW4XyPuT44UdB9+2jZUhnhu9jF2noq4sZSm58UXr
	 DcAic0eo9zPLoocnOm/eE3/bVwqcyldjIlGC8eo+9EmPvjakuX+aTO48xKhl+GtuYdGVh
	 5q3aEH5Sd3wDCCGGkpGGQnMWClFhcZrDEgmY3ydwkFD7qSJaTDQjUFdDTkicFUW537g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798578930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5O95w8tVzYNIoZg6rCSadXnjIEENylsnVug7+CintOU=;
	b=no+0xhqh7h7IghHZ2z6U6i8JGxl23FFfo4gEpA+XR9W52Ib5O61cw1JW2kyLdJq1qm1Y
	 QliN4PIWCuayTT9vTGnUbB2KafA11kkdKdL6yZn9cV2KMd5Nq13XKuUkiTemgSc6KgodS
	 TW6prOi/Sc/hNe5JlSHruYlcDB3ogqED5BL0fFxNj9tkVMSymcQqhUDi4LxKs3wDYqg3h
	 SUxtK64e1Y6YkA2aF2ehuvd1MDWWzkgXESurayODXQg1vcGltRBvH1CtgMcDVOWAKEIXb
	 GqcYliFYkEXjlKWj93c0fVNv6+j2GEyoSv9t9DWRM3n8XznoCV56RDVSUItGnCwl/ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GdVqV7GS;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35968606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 21:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35968606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GdVqV7GS
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c5d07c1fbeso2713452e87.2
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 13:15:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798578928; x=1799183728; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5O95w8tVzYNIoZg6rCSadXnjIEENylsnVug7+CintOU=;
        b=GdVqV7GSBke92RZhgd1Gwqz+QvJBRSz5LwLLhlEadCjMpYTzjFfBdEqimIPZ4jKJI2
         o3aPvwnBhQOQkB/2poHFnHvofhqm71DX6j+TVkuMtCa2+l1hns3Chl4sJYSx+QOn556W
         +PjDJ4a3s8f3Y4Otx2AjbqeuBZNi0xDhb9rXPtcCcmgzD93/ZDhMTr3DlLo2T06EEcd7
         vy+6ChgXjj6WfoXBhT+Wk+1PvbUFoDnRN/JIIHIrjHmz/SdBnItDu5nuqSV10nm6dKyv
         J4uQGFQzOrMy6rezQZJgh7hQ7hBR+PtQxb6w3he+GkfYLm7QooTLrC10Bau4af/AxzVJ
         h9QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798578928; x=1799183728;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5O95w8tVzYNIoZg6rCSadXnjIEENylsnVug7+CintOU=;
        b=EYf80KP/5+L9gnucfBXqInYb2BorOZsd+iZdV6vO4wEk0Ud878nCZ/CdJXOX0AY1aA
         DRmZ20DZ5BUL3+kY7gjDoBgFzYX2EiECoA7H7P3HN1k9Z1ahROD30gB3S7+CUBsjSXgA
         zqvKtl1ak3py/lmtPyqbnhun+40IdvXq0eTLLqv1AuYY19JL8OEk2D/Yh0LADAhg3vmJ
         gI0H5Isp7HEEmiBtS5O8ybl2QPDNF/xqkiclvs73xEeKFX1YSccticRCalWtw0VwUHwK
         95hrOwdmH5msrJ4m0kSmm8f4EmaX44nSt/U3EOK8i2KpID8gx2AIKIzpxA/Wm+eHWmvs
         vwLg==
X-Gm-Message-State: AB4q+uG0y8jy0kvWqVpW1DyF8miQ0cbglqK+k3tlWaR8bmnML57z/jjk
	SGsiD0mVB7Fv/NpexfiMFwTeeFHhNXuzfZhnHECTo5XtS4ntAb/ngtCz
X-Gm-Gg: AZFdTZdsJkUpz8tA5nl0efBwHOLI5g/EPB/nB1xzJCgtFGwwikGj0nO/H39VWfX7Zsb
	YzSls33MqB2AGynNu5gHI7VNQAamn4AKqz3HvasrjycPgXEqQLpm8ivmiOfyNF5ik6Omf8LIjST
	tawLjx8hWz9BACJbGE0ZfPlX6LCzuW6bBCQTPXQ5NXCmhJdmAgLv8Xa9L7oyhv8/sqs0H5GZbxI
	WqpYB8QresSO+sQd5mggxg+TkpOXS+t1uacagc05NJjOcR0HY7U9lASIDx4Gx3sjEgcIqFiVqCp
	slaI6v2FVVONvROiegyEnxrETuPFV0+cXxzzYvij7vFBj5ZPGqUmM8NaIkBxrHIPItmTJsX7Q23
	gNTh0lROgsovZDVZ8Fo0KcJwbRsfWf/jVniWhBGmgz+88nFsyGlHWMvXA1d5JVQ8opt7HHzyotg
	iIQDOpvnirkh6YYVJLYajzl//JB+XOozFViaAavEhXdZCd7SYsJ1jIFatezYti9BVJ+iPpqUXwQ
	vv6xUUESZXP2FpDdW2Xd8PbZhbJvvq8Prf1cQEklSXCnVAYBq/85QnpsBcRgKRDgoPy5cmfv2df
	RDDuyMeWE8XQHE6njj78jeOgWgtOOJtybB3Qqk3K4o4rHRv+eLZUK8NmQblGeLjegXDdni3uKvd
	Zjg8imFPbDVePGdVf5v41S3Lm38Innq92JWxLXE3MZQ==
X-Received: by 2002:a05:6512:a8e:b0:5c5:bf64:79cd with SMTP id 2adb3069b0e04-5c5bf647a91mr3783816e87.65.1798578927937;
        Tue, 29 Dec 2026 13:15:27 -0800 (PST)
Received: from localhost.localdomain ([91.242.55.207])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d72aca8bsm3188716e87.5.2026.12.29.13.15.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:15:27 -0800 (PST)
From: Ruslan Semchenko <uncleruc2075@gmail.com>
To: Quentin Monnet <qmo@kernel.org>
Cc: bpf@vger.kernel.org,
	Ruslan Semchenko <uncleruc2075@gmail.com>,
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
	Ihor Solodrai <ihor.solodrai@linux.dev>
Subject: [PATCH bpf-next] bpftool: Bound sscanf() field widths in kernel_syms_load()
Date: Wed, 30 Dec 2026 00:12:29 +0300
Message-ID: <20261229211230.72871-1-uncleruc2075@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The "%s" and "%[" conversions that parse /proc/kallsyms have no field
width. Add widths matching the sizes of kernel_sym::name and
kernel_sym::module.

While at it, replace the stray 's' after the module scanset with the
closing ']' that was meant to be matched.

Signed-off-by: Ruslan Semchenko <uncleruc2075@gmail.com>
---
 tools/bpf/bpftool/xlated_dumper.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/bpf/bpftool/xlated_dumper.c b/tools/bpf/bpftool/xlated_dumper.c
index d527fdfdf..0a5dd4afe 100644
--- a/tools/bpf/bpftool/xlated_dumper.c
+++ b/tools/bpf/bpftool/xlated_dumper.c
@@ -53,7 +53,8 @@ void kernel_syms_load(struct dump_data *dd)
 		/* module is optional */
 		sym->module[0] = '\0';
 		/* trim the square brackets around the module name */
-		if (sscanf(buff, "%p %*c %s [%[^]]s", &address, sym->name, sym->module) < 2)
+		if (sscanf(buff, "%p %*c %255s [%63[^]]]",
+			   &address, sym->name, sym->module) < 2)
 			continue;
 		sym->address = (unsigned long)address;
 		if (!strcmp(sym->name, "__bpf_call_base")) {
-- 
2.47.3

