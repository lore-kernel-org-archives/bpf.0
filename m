Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263913;
	b=chUu/Y2064K/bf1P/YqeY61Q9UQClbdPFYiC0S3wxO1UZOUsi/N36k1pmipS7tOXu8tx
	 mk8VN2KJ0BY+dlfnGaztThXCFYUIo2t+dO6imvjoQJulloecDwBuCm4jWdC6+u+KMYmBh
	 wHWRP//riwn9wM7anteD0h5fR71x2nKFKG0sXLxKAvoUwJ/HI0wvG73Ua/gAQ2OM1qqB6
	 edS7zlLXAiCqFS27fKySPry3Eo7SzQe8hXTBOpVXaw9RceWQddkM3VRqGnqsx669AQR/g
	 OnMFxVIXpDzAig1oh48tAmNAC6IjC+yCCvwW5GjAOzapQeGlEmEurJiuLo0NIjFX5eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PU4J5a1QGba0xBteNmuNeZ/Y5MPqjk1YAs0mk5VY9hA=;
	b=IKyXmDLgAwHXHp5Zy1u9um1xAvDxLpFe69tAcF6g9QjIO16DfrWvOdlZP3GI5kjp7Yuz
	 iZl/klISfGErI21OrULudiKYgf8zy55BkVH24t/aovcmlGgKDbilL8YINTblfjYs6FMdl
	 Vx3kyNO0Dxd6KygMe28Gb92ixlL+G9c+bYcaySoK2vDz+ZhdG0dLvBdTrM4vDQ6Gr0lzH
	 HxOk3HKbjkeks+jZfwX2EWNHQq9FV7EebK1WmeEEQE984pIomRD1RgNIAqzwVUvB1l+wm
	 Q3q8YiZFkX+5Kt9/khgHtDOYTbSVwibyMAyelhWe+k1f4ZujVDwum0wTmds+LtLKfTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vnnLpDtL;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3610606A329
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 15:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3610606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vnnLpDtL
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so2563174f8f.0
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 07:58:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797263911; x=1797868711; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PU4J5a1QGba0xBteNmuNeZ/Y5MPqjk1YAs0mk5VY9hA=;
        b=vnnLpDtLwJg8VF98hMkB9SarqD8fyRIGY3ACa9LpR9snNGf29jzjXq9fFS9d3uT1Aa
         Mp8s57RdL5DYNeFKBKTMfHVPUBUtBqraHe607Gv3FiEwiGw5dQGPWvExqWk7qlsGNgIk
         lWFft2OykqEsbZanoF8tYoHf1k+ehZnkNAMyz1NS7HkTIOqx/etaWpq0bd4FPlK1LcBW
         OWQhmPNbaNfJBVSxTSxlSlbJUsOhWU3OutKU9i52qGybV2Yhs9L+COurKLHvVKOeq2yb
         v9rXOs9Us92HJscmt+OV4X2vCsgVxZnhGf3mTrzx1yKlu113bP/rcCtyoFNnWH/0Bm06
         CvSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263911; x=1797868711;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PU4J5a1QGba0xBteNmuNeZ/Y5MPqjk1YAs0mk5VY9hA=;
        b=Gq2rTbbHmHCWSyMoitI1XVJgT0trlL26T+Ts5ApGH6ucpLD2HEnFXm6ziBKWDnOm1F
         b0g4ZXQERq5AdsXjxfVHJ2/KYCtFzcmGEsFovotpJw9K8yUhpyP0U8h+BsLNqZUGKK5w
         M+EKeeqV8vZukylm9lLTk9Xj/z7TEXaYKGn7q6R0O+B8EQeGqIRxQnp0zWp67I+8v8bq
         FJfNZgGFwT/Ea0s789dqOj8Mjb66iDO51bqZUsAFBNpz02Zhy1NE3isK0fSGkm93I/uh
         lGaR/KMNYjODEa2RN/E26UU2ffMC7JNc09F05VojbfsTgCLGD0Vr9w9l7mCHYl26Gq29
         HBcw==
X-Gm-Message-State: AB4q+uHCr+hCqDSLhS9RNdnfXq0zmAzPPPj15enJyT/W7M1+R/ePyOhM
	LSa6ROLxDnCTlJ9FwCbFH+fu0EMAYEcROiM3QBreRoY+1xV2uWKVymbjDb/GkrB+
X-Gm-Gg: AZFdTZc4MP0id9DEmvHiTE6Uxj9STKSWTx0/HBiwa6Wq6XgLxwWzlri+LfJZLj7g5/N
	v+X7ygdzIXUF7DZprevTcTVQTopU8JWhAeTZOS0w90YaGQrZ3WU4ssmjweFh4/eaK+ATPLeOSKo
	rmznEuLDecQnbCk6Jvy8245sgz+YDzAe04ydAgdT0LcCMlCIx6ByUmTvjjr54FuHEbw8Sk/f9BH
	lhtQX5CAv8bim4NVvXHOOSwbEkd23JhCGaUxf2A4aWxsgNgIhfdPHthRogsrAY2/9T4fTInfqV+
	BRVq1i4TK7wv6M06AACs5ZVYIttSktAkWgPhkPGt7Awe6cBJmlxEh3NfvGFWwFxQXvMyyqPy10x
	rJy/1KgHBT8HzlxCoANIsZN5E/UdEUkv+0/AsbEZPR4sjEuuIFVEgFE2dVO/pAK3ZXd6Xj4RzFT
	w/6NLAW3ivEr5ennNicR3Wqtm637rSm7CtcRz92JdPzcgpFW93c9D7iopLY884u+etkSKiS71LJ
	VHS4e2mTyviNq8JPI65AtTEkHF0lvRngUgc666+Og3fLMywYmrCx5egFNvbBgx0/EVsblDtL0bq
	CEvYJGW6e6l/ucwx/9hTIKZPdeaPFa9nXChh/9+F7x4ijy8=
X-Received: by 2002:a05:6000:2c0a:b0:4e0:2b75:635c with SMTP id ffacd0b85a97d-4e5593b0e13mr9440494f8f.16.1797263911027;
        Mon, 14 Dec 2026 07:58:31 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e674706b57sm10959583f8f.30.2026.12.14.07.58.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:58:30 -0800 (PST)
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
	KP Singh <kpsingh@kernel.org>
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH bpf-next 1/2] bpf: Reject fmod_ret programs on functions which return void
Date: Mon, 14 Dec 2026 16:10:22 +0000
Message-ID: <20261214161027.186610-1-a.s.protopopov@gmail.com>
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

An fmod_ret program can attach to any function with the "security_"
prefix. Some of them return void, for example security_task_free(). A
program which returns a nonzero value skips such a function. Its
caller cannot see the skip and goes on as if the function had run.
Commit 6ba43b761c41 ("bpf: Attachment verification for
BPF_MODIFY_RETURN") meant to allow only functions which return an
int. Reject fmod_ret programs on functions which return void.

Fixes: 6ba43b761c41 ("bpf: Attachment verification for BPF_MODIFY_RETURN")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 kernel/bpf/verifier.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 7ed3721194b2..d508763eb9e5 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -26253,6 +26253,11 @@ static int check_ext_args(struct bpf_verifier_log *log, const struct bpf_prog *p
 	return 0;
 }
 
+static bool func_model_returns_void(const struct btf_func_model *m)
+{
+	return !m->ret_size;
+}
+
 int bpf_check_attach_target(struct bpf_verifier_log *log,
 			    const struct bpf_prog *prog,
 			    const struct bpf_prog *tgt_prog,
@@ -26617,6 +26622,12 @@ int bpf_check_attach_target(struct bpf_verifier_log *log,
 			return -EOPNOTSUPP;
 		}
 
+		if (prog->expected_attach_type == BPF_MODIFY_RETURN &&
+		    func_model_returns_void(&tgt_info->fmodel)) {
+			bpf_log(log, "%s() returns void and is not modifiable\n", tname);
+			return -EINVAL;
+		}
+
 		/*
 		 * *.multi programs don't need an address during program
 		 * verification, we just take the module ref if needed.
