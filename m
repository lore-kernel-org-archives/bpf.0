Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318081;
	b=DTt7EMp8ihgl9H4KxKeHTwqV/DpFCTth3ORtA0o80c2iTbEzXwZ0I+rnb6w5OJpCzoF2
	 pe9iiTdxSNtIzzMUnofOzl7klg6abGiNOT1no7N+ZWO2INjlbDaH+eLqlCI+LlGd0/tg+
	 1Dww8drXmYO/ISKAQmGScJcZaRjHi7bLaic9cyFdNkUSaxqAeK/S8nutnjqa7QMKQZtvj
	 kgl5lwQh89JKd2C5DwLL95HhQQZ3HDR2agDQALlalP52XGdZDqw98rqAuOvaYlqYGFZOE
	 hrBvYrkN8MZ4c5TAB7fWWJ/dAMmpqrUN2Fn7PY3zfuYTkYoHHkjY3HRBweqd900lgLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GrwUD4GplTlZrD3ukrq4vVdeqsvhfC6s0KPmzHRZqlA=;
	b=mjA/hwjoiEnborHnkCAaRm3iXOyBylAxPeUA88UWqI2SMDexsDP/R7p+/kcQXpRe4Lu+
	 PaLrRVE/oVLoyL4QTixGHRjrhldVYqGW2evQMuCFlONCH2onmAy8zNunNbGwQcjRIyaPZ
	 j92k7iIBxpHfQC4SxEy9CDQqzue/IWuC3VINxr36T8lrkvYaXSJ5Soqr7i1EDmR9IuQq4
	 7GymOd0mzzSqbA+7/YhTjjfgVhZ7Nyi1NtKg4Md44OB4slgWT5fctvbColqPMGShwgZew
	 IOdhahrCRAxVow51l722vNjEzON+mjfiF1X7PiWoBVXdjhJ/98yNuQAZiG0nM4E9I3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3qbJuct;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFD4606A32F
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 17:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DFD4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3qbJuct
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e09aa5264so56799f8f.2
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 09:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796318079; x=1796922879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GrwUD4GplTlZrD3ukrq4vVdeqsvhfC6s0KPmzHRZqlA=;
        b=a3qbJuct6U+kt8e0gxThA4dVwyvB/HUeUhfeSRHxXVaskg6uwyfyETRoschemxkvAw
         a2MSat/Pj5su+V3eutfKG1/spLYJvhpav8SRaApYlb3QCWpn7TH/iscbJv6rpKaRcGuN
         E4EeNPQqH88vlR1cHxytuR7q7K3hn08tHfXGLbOV8Z0HZBXN5A0SjFl2fKV017TZ9gxo
         I2qsB7UuOld/WpLVKKOakrTBDeeDul0oH8wVmBcExEsj+GS3kM/5c1HjJ2ixYGvh5/PV
         SIEBvFK2fHkiCxthqYR39fHrF359zZOJTkocJEFIMj0GoR5GKf+F6LA64ID/PQNmBq/u
         7iXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318079; x=1796922879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GrwUD4GplTlZrD3ukrq4vVdeqsvhfC6s0KPmzHRZqlA=;
        b=kHPaJpla1K/7LwXSQvvI0+sbqQXUlPsKEG3UYMSFhGrVkDvHCRrpuJTcvnC5orKQC2
         5TQF7XnxRiwPyJCCSNCk9AfIustoxK01CzYTsr8a4vQS93guapz+5lY8jUT6l5kUEfRS
         t+G24eCWLNdYZDpPQDDOWdZBJpVsHmuk53jtFTVeQkT0PG+3JNKCPBpTvQTvAcI5+mC5
         YjocjihIOaIQp1IIAgRu+J2nc0DkEBpfzIKtsKmcpWC4XMCH+x+RZFQANMh8Bnct4EC3
         Ubdgan07bXivEM+izVdyS7gS9pDyyX3t5dRX1B8etRJbL9ZObSSYu252JWfL7ImkxhSr
         FADA==
X-Gm-Message-State: APuU4Z+fAg9f0d6mKNI4luJVWF8L7d/eTtNXsCx8S6/5fnPd75nxr2gB
	/QGOmuPnMJaEo8iFYfa7dFcdzFXzx7Rt3DLkMyfIpV/cLtBurhmeiF/Q4StaeJq3
X-Gm-Gg: AZFdTZfLSFT2ahO54qfnkELqfmiFVMfC+2S3igySHlJ2rejfSKqTeplMBrj0FnjJAQh
	yRjoEHQkQrSNzvDzfNdEG7FoKI0SXlZghWLSRvrDl9VmlrHHQvrKh8CaZjhoRhtIlWc8P8ZKhmH
	C/LZsMG5U+ED/KSBUVqoKexYyeFpJ3Gwv59Z1LF/LEb7JzFw+q4AZF9wp0KZ2/zYt5ScfMWjfRW
	hK9wIuepKZ6WGKMONsuOV6DB8EQBqiTzJI5ktDqifqryw+od5mEf/h+QorU8Uvjn/fkJqbEwe4K
	q3Y4yKuYibt90lzE2NN3Rq/JzZvf111bIBYGOA/LSBrYgftZvSvzkQrOeQ6iBHPVUxjpb/9mfnE
	UPa6BbCsERmvCtni/AfLtrAceyWCUFPWJ4jWkJ7uZdnQJUHedV2e6k2zXYq3+Y2IGA9+XNHS6kJ
	/PUJQpBbBMsSTZOFJqXmILpw11vYggQTfooq2vYa4WgfCzJPswILnN6gSfTnB5ToB3K81/6T18M
	FFmN7UTdYb+KCxHCZufc6lBMiXDYF/icvwWRYsqYv+UAFJuNgomgApcl6gMPDzNri2u3xtEEFwC
	WumCTOQOrKC/zFxwWDGeDxW3xPl3Be00L33/kBUoCn2mZwY=
X-Received: by 2002:a05:600c:a08e:b0:4bb:647d:dabe with SMTP id 5b1f17b1804b1-4bb887c3afamr919100315e9.3.1796318079348;
        Thu, 03 Dec 2026 09:14:39 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9067846esm906409615e9.4.2026.12.03.09.14.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:14:38 -0800 (PST)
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
Subject: [PATCH v1 bpf-next 2/4] bpf: Refuse the vmlinux prototype for a module function in multi links
Date: Thu,  3 Dec 2026 17:26:13 +0000
Message-ID: <20261203172617.1137735-3-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203172617.1137735-1-a.s.protopopov@gmail.com>
References: <20261203172617.1137735-1-a.s.protopopov@gmail.com>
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
same name in the module, as bpf_prog_load() does for one target.
Refuse the ID of a vmlinux function there in the same case.

Fixes: aef4dfa790b2 ("bpf: Add bpf_trampoline_multi_attach/detach functions")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 kernel/bpf/verifier.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index d4598b6cd440..22e25aec5033 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -26968,6 +26968,12 @@ int bpf_check_attach_btf_id_multi(struct bpf_verifier_log *log, struct btf *btf,
 	tname = btf_name_by_offset(btf, t->name_off);
 	if (!tname)
 		return -EINVAL;
+	/* The same as in bpf_prog_load() */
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

