Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398532;
	b=JssgfVr9mz+KaDVOPJEWymh8XUuettVwS0mDWvtXgmmgqZmOxOQsOfBZaCK+4q8vEOHo
	 TmyboWUac6885GwIdSPIQJ8xGf890W1OAaHKfWINlEeT1J7e9u7iTnQsuNI6tYecf85kd
	 m1SYr+88712uSl14R4yDmh0K89cugSd3y0GXGsg6jnGLDqRVGW4CKEB7tCOKO5zAu/FYu
	 rt75n7odGdjss0FdpU16LqeS7MtYAtKR8HPINz/yQXvYILDqbSOV0nDN9FfDhM+AvwZwX
	 G1fjbkwrfkDpzzjUaCW16ZlOcemVyn7Vch9YDhHeCuEacV1W5Q/o61iahvcltesymcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SKaI5pBBP/SofqBE0TJkxbzC2k8Ybx0OgBN92GFeyw0=;
	b=Zm75rbz5YLDAZL2WCHPBSOC7v1RUEBPdnP8yHfPvDlEmHa3lQMvuvIT050T7OormXNH7
	 VRgQDsVJoWVw2Idu1Rv7cXurPGohSprlv9lf3OO+035r/GCQes7WvUvXCTQu5Fyz0ULPf
	 EYto+jNq1pampWzChZLvwwgSiFFVe/iKzCAl0C93Xk1fmzQbpIxs1sKW1bm0mF0N9SJGs
	 0yx0AUgiKdZMAnhd8nyKxBQniqPe8cHUT4vUH4ZEN5Qn6blRg5Rpo99RtWTaIOvz1vp0g
	 z5lkPe/wCkemlsBx3AxsSu5P3enDLz3XPwZGhXEOguKDJS/ekTfzYPunvvlPiFFZZBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N29ZCn+u;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913EB606A339
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 15:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 913EB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N29ZCn+u
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48dee593f18so1116725f8f.3
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 07:35:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398531; x=1797003331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SKaI5pBBP/SofqBE0TJkxbzC2k8Ybx0OgBN92GFeyw0=;
        b=N29ZCn+uLfRV6qOmGeWg860faIEesvZkLrbALKOEElvroPDzSkO+JLvBU99/e1lBaa
         6UxVR9ZwUBJoRu2AFaB2BwSXPbGukEyiVp2EirH1HNnoVgHg4ygFT3LGpYhZAkwfykrW
         4fyosuU1rhW6rs3oM4fjNGQx9MfGsy+XpGks3RVoNsh6g3P9Ovw2MjPj13SVjZ5vkhqS
         TwY24ZyKjAkRscpugqvuGCwXKXTWjxS+iopHsZhVYH9TBFo4dQSNzFW6XP6gF8IT6frR
         DTNxFgiRv1K9DKvUu2hU3SA+0VuUQ1dYqDGcA3Z2H/br6e/8YfjHAiDiTG3B3h8ELtv7
         ddCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398531; x=1797003331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SKaI5pBBP/SofqBE0TJkxbzC2k8Ybx0OgBN92GFeyw0=;
        b=XkShmG7IBnyzBdqOnCjh1blTfs9gWhaHkAJtITppejJgkTEqsBRJnxGCx3UQJBnyiw
         6R9WKv+ysi4srtOaUMTg1gb19kH+nIvQnzPHDghAzWHqrjtHFlD6ARVorYQlmX80K9ta
         v5CxgDoFzXzUsZE7s2Cio2CjVaIUapXL1wcIVY7JMutNh9vIdascfHh3oDhZV5KQpWWh
         Wds2rJ2qUN94kh+Q2BdrQV+uIfLOEWDWmXOThPB8gjLIdodzdO9NAJv2PtlmBpgM6DY7
         d3Gf3Zh1k5YONglOhNmxXI+nLLWVqu1MoK5zIblrm1Vyb08VdXh8C4MGOvENsfs4CvMc
         P0NQ==
X-Gm-Message-State: AB4q+uEM1p7yl9l0pyQDyuBs4/eJYZDTMAC/5ZToU5wxKXqtJwJgd2si
	hiqqoyX5fKnR87wDM0lxe1lL/BBjESa3DQklwHVyxIsblhUaPRCLi1dAzdCItyDn
X-Gm-Gg: AZFdTZdC0f+5KA+8lNVUs5TIPpOFOtPlaL/SIQ+yqUiLBjIr3blAWN4gjQXNzd3sM0y
	W//+S0re2nup3wpYumKBkHNK8PEfVW2CwhlosLCQj7rgz1usrF1l+XSH2imQ+vf0rOJ4qkb0ofe
	/Pi0OeUNb+G7vmgfZ0NfxZ95O0ZOuI2xBrExJ9sDe5wHVb8CRd6n25Z3QHG/4vC4vwf6QHoWhve
	i9kcW5dq8e1s/jDmWSQJLnLrZgKLA8w2fyM20K2S8ZA1M4wR3Q28TNpXpiig8FQjKq4TToy9KuN
	FUzhOzpnwgS1zOyQLthN+3vZhS4RJg32BU+sAd24OHRc1i5HCDRTE9XUFemec2OVCjKIYw9JTSp
	YlCLfxVWtPSibWdTpQipXb2cQPY1690nG5pskUtGuVDShi14PqXKHn2+yszx4gxpmAwz+jY0LU9
	l2DWc2+DbK2O+z1CDJLQ+8Sh4TNPnW3ZQ2CrakHEen2dwAyEzF3hLHZ31Hb4VRiL6+hKR+6dUad
	dZeF0eqv3nkcwkknlK2nIU25qMWCkyiV3DUk/ss94y+kt0ZQKe41UHkvwu7uzA6AdaF0GYkj/Sa
	0AmVixYn8Y3vmSgE7nnxAb4MvpV8C46iwZuUbzQ/aQPXoqa3eHbmoCv/lQoau2lbrnrj
X-Received: by 2002:a05:6000:4311:b0:4d0:6f3e:382b with SMTP id ffacd0b85a97d-4d1dd3aed96mr4553129f8f.0.1796398530871;
        Fri, 04 Dec 2026 07:35:30 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fbcsm5922841f8f.58.2026.12.04.07.35.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:35:30 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: bpf@vger.kernel.org,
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
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Viktor Malik <vmalik@redhat.com>
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v2 bpf-next 2/4] bpf: Refuse the vmlinux prototype for a module function in multi links
Date: Fri,  4 Dec 2026 15:47:01 +0000
Message-ID: <20261204154705.1411391-3-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204154705.1411391-1-a.s.protopopov@gmail.com>
References: <20261204154705.1411391-1-a.s.protopopov@gmail.com>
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

A tracing multi program loaded with the BTF of a module gets the IDs
of its targets with its link. bpf_check_attach_btf_id_multi() takes
the prototype from the ID, but the address of the function of the
same name in the module, as bpf_check_attach_target() does for one
target. Refuse the ID of a vmlinux function there in the same case.

Fixes: aef4dfa790b2 ("bpf: Add bpf_trampoline_multi_attach/detach functions")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 kernel/bpf/verifier.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index a6bff31c462c..8e4a62b443ae 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -26976,6 +26976,12 @@ int bpf_check_attach_btf_id_multi(struct bpf_verifier_log *log, struct btf *btf,
 	tname = btf_name_by_offset(btf, t->name_off);
 	if (!tname)
 		return -EINVAL;
+	/* The same as in bpf_check_attach_target() */
+	if (btf_is_base_func(btf, btf_id) && btf_has_own_func(btf, btf_id)) {
+		bpf_log(log, "Cannot attach to vmlinux target %u:%s with the BTF of a module.\n",
+			btf_id, tname);
+		return -EINVAL;
+	}
 	t = btf_attach_func_proto(log, btf, btf_id);
 	if (!t || !btf_type_is_func_proto(t))
 		return -EINVAL;
-- 
2.43.0

