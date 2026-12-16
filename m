Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426291;
	b=pCUCL3HrLoNOd6RjhOoTLLA+7HUmCTx3iKbDISOKmya+9vD57RqrPFELSGukVP77V4bJ
	 tIr8CDTfWiCDdJz/uPioq5m3loWxHnkXmKVTyni7pr1+wGd9s4hsGb510Ut4tWhvwJPOS
	 5shFT6+fVMbeV/xRyIif9s/HOL4Ec7glo6ModB8MoitXIfDu0eJd35LUOUQ0P3CCpBzQc
	 sSucONx2qZdTkcK87kwjpLs96hok8fCYDqxChdrSApul+dcCcAYGwT48I/IgNBsoqZBOK
	 35VzW7vi8Z9T93gOpI+yHkx4c4tRmFOsFw8GrW2s5mZH9PRxR3PwXghfslERQ+1wEnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yd19gvc3/ef4v+aFyKPyJmZ+00VkkqA73DgsIF6TPoQ=;
	b=fT1a8q/qtR95RG2hhaT8PKMFLPbJi8UQQZXojqxW2p1cr9eNHfMYIYOW8wRVt/vaFKZH
	 87OqBCc28rCEUFVvCHw60PQ1a6K+Tiz1pn7Pp8OkDKRtmB1JhZXKHGZwHHdNN9FsDVALm
	 y/cIhpdKGp0VSdbUP30YZMuVDydxukiF0z1iHj/5+VgUhYlJyOA80JaYtZ3wU6RVd2GDe
	 2n2aZG6iGQsvLhvgsewqf0CxjubpLUuVy+H+CcscFsMFziLgy+I7ihV/I2rIH5H/XHvA8
	 JlSLJsuEGg5QKt90HUIFNaKZDb5q07/tMMZ/PaqAkVLaLDieajZzrd6piNb+47Xr8JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=blmo9BBJ;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6154B606A327
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 13:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6154B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=blmo9BBJ
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a358881793so1209663f8f.0
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 05:04:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797426290; x=1798031090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yd19gvc3/ef4v+aFyKPyJmZ+00VkkqA73DgsIF6TPoQ=;
        b=blmo9BBJH4E65YahOTPapD5TZDZe3DufvnWSr87VR5jU0H77EP262jcydLY1zVtdUh
         x33rixZia+bIT5jzQmcQ4ML14Iq5paX1ahOtanRnbZ5fxlSuHO30xxCUhDeArY3P6F36
         yADPLlmYL+JUy80SiPiICcdrT890R1AxUjtKdMjjR8eRFn1vebviEPm4MTmRrSnpdHe9
         4eG5gF8Kg2WZx53YukTrVG1MvdlvA3n4l67YwpQ0S3hIAgXdf5qoLU9Ci6hRgPNfT2B6
         CXl27vEjlGHOX7qOm4hep+jEANeAZ1NG1W0/kIdKxLl7+94Nu1N2EjkdK1wuw66BdOg9
         lm1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426290; x=1798031090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yd19gvc3/ef4v+aFyKPyJmZ+00VkkqA73DgsIF6TPoQ=;
        b=BvO3xdXhx6oIVHSXInrnc3SWR8PX2866IDQYk568z2ECMAVYYAZ4ndsdbCg1bNuzzp
         MxNJPs+LjteZcIFCdtuYJah+s9SGUE5Bb0vraBGSBX+v4DnvaiAWqiH/J9HwsXcaGreS
         mjVWPigipVep7pONCr7XEbx7gw8yeUL9FLJA+Yk3c7PUnHrIHjujnKc6kqFmox5L4vCe
         y40nMymZMXwEq6dIOblCEU+VgSFL3rwscdkp3CEOHlzmTVSSdj5PKFu/EFkdhlKjgxOe
         SsH2RqZxaoAyh6zxztpBJi0Zc52dEHt2gmxAcM0TsSKEXNdusA1jYSuxc/T3b14deSAF
         e+nQ==
X-Gm-Message-State: AB4q+uFQF953oisEcWqxBYHiZulegTq7kpf6iYa6+qjsRW8NKrJLYXig
	+hQaJdDvRJK3bAePdqv0NtMOenIoEdSJh3YXC/+QxpDLqDiFN55onJEM89ekzweu
X-Gm-Gg: AZFdTZetJcF1YveIw+ygQq34DrIte6FddrvM6mTtc2zODcQHbBgZvaZ5Ipbnl5Tz3Ho
	v5gfyU6umL48Qg8NSVqywc0A+yORTOG4jF6SbzD2Ms/lxmJl2dcijMqRMH+BYqSLsOSsh1Gn0C/
	c60hD6tpl+qKJ1yImURaxOGXpj3iCV/vTcRzJWXuAsGZ3OULXu77bb5DG2lVhpPtStL6AJ/Zagp
	8MdyTNTluHxD3ttNmd5IihbHxCvztlWvSN4oL/qmuj3uA+h9AqOlWNaQF36WPqah5l3Pk5redjO
	0LkpeVjwdgZbIlxQi52iS1zvZjTHt5k9MTcgNtBLWp3TfFw++WEL27dXKV+x0LdBMNO5JNtry7u
	WtMtLF6XDVxR/xBRK2qXF1j+z2Swwqg0YQogFy7VTrcoQndHrOR5P8ZcldjruS+yIsAHq6XtT+6
	x2EWxM+oAgac6sgHnqFRg/qENMp23C6qCSFlzjIq9SX25FyLjoKySnEL1/kTJJxeias6lxYehCG
	zn+Kcq/f30Egp9+xxbGaR8mBmUhIAL7a9vLyaernDorkVHTxPd/sT2yNJrZfLH1aVEpCPAprCgD
	hTwz/G9Y87ho19i/SUzzmMvp205BZ0OJ1WK/TCuc2A3oGqe+3I7FKxQ7BMbBeu6rMB3m
X-Received: by 2002:a05:6000:24ca:b0:4c3:c220:c1a0 with SMTP id ffacd0b85a97d-4ea5d095dd4mr4395672f8f.56.1797426289605;
        Wed, 16 Dec 2026 05:04:49 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e640sm5590294f8f.16.2026.12.16.05.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:04:49 -0800 (PST)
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
Subject: [PATCH bpf-next v5 2/5] bpf: Use the prototype of a module function in multi links
Date: Wed, 16 Dec 2026 13:16:37 +0000
Message-ID: <20261216131642.27619-3-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216131642.27619-1-a.s.protopopov@gmail.com>
References: <20261216131642.27619-1-a.s.protopopov@gmail.com>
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
same name in the module. Remap the IDs as at load. A vmlinux ID and
the ID of the module function of the same name are then one target,
and check_dup_ids() refuses the link.

Fixes: aef4dfa790b2 ("bpf: Add bpf_trampoline_multi_attach/detach functions")
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 kernel/trace/bpf_trace.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 2031c3727320..908135a368d2 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -3918,6 +3918,11 @@ int bpf_tracing_multi_attach(struct bpf_prog *prog, const union bpf_attr *attr,
 		}
 	}
 
+	for (int i = 0; i < cnt; i++) {
+		ids[i] = btf_remap_func_id(prog->aux->attach_btf, ids[i]);
+		cond_resched();
+	}
+
 	err = check_dup_ids(ids, cookies, cnt, log);
 	if (err)
 		goto error;
