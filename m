Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880032;
	b=Tk8NzG/LLG4SnK8sUUChOVoeveBbM+ShSm0ZCJQiSk2iobJzBROl0GgLb8zWQZqAY1jn
	 O8F5SlH7lx+FpUJP5ZC5uMtLKpWghaLPV8rglmpq4BAUo3stOjNR1e7PAbAtzunq+2Ntb
	 JEUvLBpYEhnhi1vjIYWfDsPz2LacKpfAl8TkLSriKrekUb+2uXq8eeNnVEgGep91ohIQa
	 yXmUYmSbiJxEAn3hlgExmeKaxShgKFThu3WMNLodHT98XJJylwNZI3B3YJkqS06kHoaMi
	 uTuaxRaQV7d2urvz1fA2j6zX4M5WfoYFkkzL+o6DriWFGFJVocFujoSo8HQ/6ysGTzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=St6z5/3iq7y+anuGj8Ts9tn3+Mfgz78AUYsAmrbxl5g=;
	b=4/u5w37/xRvMgNtoQY7q5w+FWbKD9GfyNSvHFrbieGiBPrY5Z2Yd+IFdrNHFd2cWN5cm
	 wAMP4fVZPEfr1sLdgDna2CO+HJdH1r3Zu9KBN0OoAm0m3Jmaf8cQyb6jx6EKXZAOYczUI
	 T9AmIwNd7Y4zsQynuvOmE6GptDLoPif2rBMeQy/zxQlRdytvXlM6jmOGDA3L5uwcEzESS
	 9gSfqCSaGk7ovwyN8u98Dq3ATsXtYOSl9BYCtA3MNFNWF2jLwHtugXjPkSRjFqOnCI7/0
	 pc+1fk6YzTiNkzIltaMFkvHHWAoyP9Xizbybzvgx1nzxrNEirwIhX0goJU1MiN5eJfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZVnOh8H1;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A02606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 05:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90A02606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZVnOh8H1
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a9be758734so1334949f8f.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 21:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880031; x=1797484831; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=St6z5/3iq7y+anuGj8Ts9tn3+Mfgz78AUYsAmrbxl5g=;
        b=ZVnOh8H1VNtC0nW2nlMgqdem44o7x67ISMUmNfO3DXYUaVDwQQJQWXrrTzeTjFuq6b
         zPXqOyvZ4Rr5rj2/BsUstK0roIIw7V4gUW97Kv0aNH2VfaxEtCfhOj+t7oxuNFaInbRN
         Eeb1gDyMyOPOoaDkNhDFsF1wz9n0wrTXexdfpvHwnE2zKNntSY6GMEUYM2X0oohkfvFI
         67MU9mif6WQcFoiNMYZBEvTupsnVQwFUlOoLqEekJqmEWnUqkOJFbgq2mCDYRu90yZkD
         DXL9vd3mV4NH96NwaJn5ayRoFP81cLnrKKgWvPhayS1RqAtCsmvhujsN0OvGMV8u1Dhw
         8EaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880031; x=1797484831;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=St6z5/3iq7y+anuGj8Ts9tn3+Mfgz78AUYsAmrbxl5g=;
        b=DOTarpORll8leAueDT4bMKG+zXo66DAOhsATKQQW/QhGWxGmt9eRVZYpcBEV1wnjrj
         aMU31PUfndGiUAbLxK4uNUEOhO4o3+jHgQTfxfH/L7xP46DCRvOMnBCS+nZW2ysmdnHe
         AgMI1cZNMqhNukECVo1vhwwhEI5BpyQbCmjOEZ+4zyniDFa+BARC8gjxM2CtPMJsgJgt
         z2NEinHoRLGh3yIPe2nMHO2dKo/dStXESzuiVl6M+xVZdl0szn7VzNkDH6yH3FECzELh
         oRLHHPXB9IxCAIGA+ORHLWsAepFMiGP9w1z+8XHbbEvRKNtDzah41IiLGO6JDZQ8LJXl
         HNcg==
X-Gm-Message-State: AB4q+uHLbnQvyr/ti1ylfczYZjZqOeYZkUe1nKr6xNvLWa/dp5/eQlUH
	MFQ1Lm6XRnIafUjdydpBdvEAyZuNfb82aSK5JRwxavbhOSQjApGDyT5bn4OO16o4WZcpHRaU
X-Gm-Gg: AZFdTZe8vx5rceSmMGXV7lx1Mblx3PrBEm+6BS6ot88Uw4u62eWp2DD+8WBo8MUPHlM
	672EziPO4/XAco+eGyhWGulo7rW4TOLn8WPbxaQGNfQ0/8Fd6apIRGoF61wmHROpq13KgT/Sx85
	p1QUq9LLPHPQ1Lk9lR/jCL6egccA7ogCihZcEANZXjSxBzBtTwtzjWbbcJk1hM7Bw0CfFm6UfYp
	s2qQ4uBBYb1rHTgJiQ0rPU8plVWFjes+bynXorwbIqs7q7WZfDO28uu+LH9o7clY43Rbx+6TI1w
	9+XAe833L+d6QVupdGwopVEWFr24egUy0YjVKYO+BrUtY9Ijs1DULjiGCWJ39ALjJGeyzzjX40O
	FrCkmmfkyjOonvM+JDCBsMpbM3LJ5TZrajMkojnG3+xt2pricM6K0F4xRKC7T2PUL7zdPznupkl
	f8hGJRWqQjXCaCTjYUvDgCqZ77P0utyBj9hDtsi8Mh+dPsm7MRGSJppoNGtHIqnjD5hP8AttJnL
	AGZrZqGuy1o5JoU6B1Mwdh3GzhHi8qKBadtUBmQ/AWdX8U2rdgO3F8tVxRDDHTss8TOmatQXyQb
	2pK6bnE7MOyP+WYB9Mb/n2hIpFkNdZCRBdpXe6b1or2NofW35rs8NdFsb9XnT8Edz85R
X-Received: by 2002:a05:6000:1789:b0:4a4:39bb:970d with SMTP id ffacd0b85a97d-4e040bf6df5mr8073438f8f.2.1796880030889;
        Wed, 09 Dec 2026 21:20:30 -0800 (PST)
Received: from 164-37-236-41.. ([164.37.236.41])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm10562283f8f.56.2026.12.09.21.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:20:29 -0800 (PST)
From: =?UTF-8?q?Mehmet=20R=C4=B1fat=20=C3=96zkal?= <mehmetozkal12@gmail.com>
To: bpf@vger.kernel.org
Cc: andrii@kernel.org,
	eddyz87@gmail.com,
	ihor.solodrai@linux.dev,
	ast@kernel.org,
	daniel@iogearbox.net,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 1/4] libbpf: Validate the return type of FUNC_PROTO
Date: Thu, 10 Dec 2026 08:20:12 +0300
Message-ID: <20261210052021.119122-2-mehmetozkal12@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210052021.119122-1-mehmetozkal12@gmail.com>
References: <20261210052021.119122-1-mehmetozkal12@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btf_validate_type() checks the type ID of every FUNC_PROTO parameter,
but not the return type in t->type. A FUNC_PROTO whose return type ID
is past the end of the BTF passes btf__parse(), and btf_dump then reads
out of bounds when it orders the types: "bpftool btf dump file X format
c" on such a file crashes in btf_dump_order_type().

Check the return type ID like the parameter type IDs. ID 0 (void) stays
valid.

The fix was written with the help of Claude Code, an AI coding
assistant, and reviewed and tested by the author.

Fixes: 3903802bb99a ("libbpf: Add basic BTF sanity validation")
Signed-off-by: Mehmet Rıfat Özkal <mehmetozkal12@gmail.com>
---
 tools/lib/bpf/btf.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
index a4bf01403..189d0496d 100644
--- a/tools/lib/bpf/btf.c
+++ b/tools/lib/bpf/btf.c
@@ -755,6 +755,9 @@ static int btf_validate_type(const struct btf *btf, const struct btf_type *t, __
 	case BTF_KIND_FUNC_PROTO: {
 		const struct btf_param *m = btf_params(t);
 
+		err = btf_validate_id(btf, t->type, id);
+		if (err)
+			return err;
 		n = btf_vlen(t);
 		for (i = 0; i < n; i++, m++) {
 			err = btf_validate_str(btf, m->name_off, "param name", id);
-- 
2.43.0

