Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798261300;
	b=xdDwv8X1Qq7KAHXbVN6AQzhsWi5DY1DRewjEtfQjmFmV8/kRLWrwl59mEdmEfj+L+zOd
	 Fmem5atkycjbELrkac6o8wnv9NJ1ZJMBGDSl8SA55r3xQU+vENoukqjqgMZoK9SMWrexF
	 DgduLD+Wub44dLDHDA8hQKxPYW5Q4xjgTUgOUidlhbDD86VPw9T/DDe0Z0hWHfX/fqhjL
	 5TysAe80pp+hxbU3FTu1ulbFoqXLi3huxNaOFpcPPpHDTY7oBcIW+wCoXSp7eFGQSucPn
	 slG1JVHQhbtvly4mZycFi5P7/cJUQbLw7WtCUdbLcEo0cgwF/z57Rvk9BLEwLZ49tmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798261300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=J3kyg4+bAVMQ4a8Pmh2a60nwoY9+9edPQZkQyLN9cy4=;
	b=BzB6zCTBvLXtQEGdmQCO0/wv7Xwak1mX1QQbOFGh3SWIKNsG7i4xLsBbBqTgG4MCgupr
	 RZPoQu2odJ9dW95Z5prfWe4PYnfmz7HlyIFctEIg3I0aihVzdbKqFifagffw/zsSIsX7Y
	 jUJ0EEu4eYnjAI07ImHC1Y0ulEpgFAQIrG9Llarh2YmqC3EoFyUzz2ryi8fM/muJxl0pe
	 BVaMI5ZX5FxXWiy5sDkMTuI+q3ivgrNN46n0jF77CIleEtN/ouTClDZKs5jGgQ93NPmKb
	 ZIH4OYTZzLY1Hv8Df0JGJWWo1MlhtKRrdOkDWs01DVpQ5dwtLK2w7oGxKnIRRyoguvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozEqF5nt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.68
Received: from mail-lr2-f4.google.com (mail-lr2-f4.google.com [74.125.230.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 413F1606A321
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 05:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 413F1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozEqF5nt
Received: by mail-lr2-f4.google.com with SMTP id 38308e7fff4ca-3c2789ca991so20555261fa.0
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 21:01:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798261298; cv=none;
        d=google.com; s=arc-20260327;
        b=r3n5mpmNZnqPz5gsn92SI6evu3N77Q9PTzpB66kVoarw/wDNfyh8kF5Jk4axBHy4Rm
         lOeEHpjOlZEYH2HmtS3tZZSTM9Y0+dVNDhISO2HaMTNdELok6vL6TVzsDXvsvUu4F7Ww
         Z6uVib+DU4MXZb7FY7YohTEh3w+hVwEhzPexMApeKb2hC00+drZooQLpnIPklOJL3otU
         Y+GTjrDptw38qRQATwEnfo9LfjotPeiHjFGU7Srmhbm+bkoKmO/eCtzTBOHN4dzngrAR
         1QniqaBXEfdCq+jhGcOyFOfwl7UeygexjBzd/TcjDcf6yGVk63fU/ZL6ew3mPdwXQyF8
         VUvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=J3kyg4+bAVMQ4a8Pmh2a60nwoY9+9edPQZkQyLN9cy4=;
        fh=E4MHhOWZxdSSYeBe5974mhjCxZirzFmIlnsMHwnTDPY=;
        b=p10O3fz3BgWxbx6gbmfsEcXq64ZhzWberyj/0IOBS9OWAq9U3owq2hbsgdJiliopQX
         +ttTyHjshle9FDG98gLuJ4S0grHNzPM4nyc8QDmvEAQJekZwP/c5I4l1RWLU3TAGBJBW
         x1wEsK5flVvNlTFRIb2G7euTHBLAqFKeLvK0LHhTtZ0QpCYcgMtX3eiSsExd227C3JAj
         AUdliuXfNUe0QQ2BQfBe/vW1ngdV+1ShFyCY03PqH+xD+hNIYoAC8MH+1acHmGqiBbFd
         oUehQPzAkxZEngwIeXkXiD3BHurVXeD1Tsf1zg0Pf9X3XqKAoIZVemUE5Km61Jy9uwMh
         94CQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798261298; x=1798866098; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J3kyg4+bAVMQ4a8Pmh2a60nwoY9+9edPQZkQyLN9cy4=;
        b=ozEqF5nt6hc6HzZFK/gkgxzq6Y9fDBZFBnPBovDHO6021tSmByktDmjSSY8zDQjsaP
         LF4eY490guW1cU8+WclXP9cOfd2+mK4tBAMmmrSXPAxeCBIGX5zufkNoKAqww/l7NUmx
         z7Nid/MaLpkeW3iUuLd5SerjHu3q9YF0xrlZk/us65xiS5IEQC0OSb5wS0POSiRXBUfR
         jznpaGyySCeNyVKqf9YFZwA1kX34z3JBw+/9KmulBeNDgus3YlxP+sl5t7fFc4yC9lIa
         V80AuWFDfjkChmSwi+2snWnVAiFstJvkP0XuHEQsOulZzdaVGK07CYuL6Z+fhE9Y5TFX
         mteA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798261298; x=1798866098;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=J3kyg4+bAVMQ4a8Pmh2a60nwoY9+9edPQZkQyLN9cy4=;
        b=s1QPG2eqwQ/1j6d2/WtXqc8XizHJAnDWuc/DbWE4vzil24yZY8m/hqcflCkhQcZDtf
         QOo6DoazBHdUwunBFeXT4m6qXLouoG6kADamYuc8SpVUtyf2lr6vHY6xbMYDpIRBKP7B
         ZK7AywNx77tXjRb8TM3CHHX6AqxNWnO7QoAckjqycBo+w7wY+aZ/DCSMEUuz0+/OLeg4
         TlsAEQbHq64p9fwInjmivb8CADFahQ7EQp0yKiiqB0+Z80e8r2g4w42D4BvuUDALAPOi
         b+8o8kkdEHxckrXwG38GqRT2mNc5edf0kJhA1Jc98ljKoaFEpJ6d/7dCdeTOYlxyXRCH
         Ue+g==
X-Forwarded-Encrypted: i=1; AL+hErFEAIQbgriTKEpw7q36YO0l+6QA9j4sUcJxn+qftLb/xtPYvFrRFDWAVAmljbsbopWxb0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQlI3Ajln1YIbtXMcA2spGcVGhquKt43Bqgvy/VInSA6pt8av8
	XwI7V9UuLarqCa5QvZOp9Kok5MbSHOM0fx0q2j7mkLovLAMXWrHaUN1uwc23D/XXliHRU/qAE90
	vKMng1YrAi0bbePN1tv7CIY5T+l1BmHw=
X-Gm-Gg: AZFdTZfux5vSoRhCVYq2CIfiY5AKFPA7/TWfpF51TOVPA/Y6yeHDm19DfNuMhXQeWXS
	6BiQsTkTkhjMn4XrjK/cq3F4Ie/31ufNVMuza9xvx06lodHXyk9juio+sWxS+/XhRXd9aemUTR+
	lZx+BRJU8OxSTEA2KXMxRqkeBj3ZDXA5LEMKXo0Pas+irpSyL0v1tSE8VkJl/zsfCsOgEbOp95x
	Rkk38o8DbYAzqqSZHY3TPY6xxmGH+Nz/Fi/kyTl4+k7l+a5ghsc/ppov8z6rPCQ0ZfSX7x6+ys6
	CuiH4kbf+H/B1NI9AkStlFYXrx436lC39Wr4wjOXOLpWAz3y6pt1jPjEBZdwJXFzjHM5YaaxNxi
	CLn1CDFpfm0IFkqFPjiWUpy6t26q08xR/i3DNQZe1GDl2ZCJ9rOKaRnKwLuVyoD3zeemIxbq9jU
	PwtEJuepIFbtOiEWsbr73/9x4hXg1nuTUkCOndK988FSdQynoU
X-Received: by 2002:a05:651c:a10c:10b0:3af:f419:970f with SMTP id
 38308e7fff4ca-3c254721a17mr19025651fa.23.1798261298239; Fri, 25 Dec 2026
 21:01:38 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 25 Dec 2026 23:01:37 -0600
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 23:01:37 -0600
X-Gm-Features: Aa3M54q-qzaD9mEpEZm5e6GnwPIgANA9WvNBQUvwol7CVXjt918-fj_-ZOJfx28
Message-ID: <CAKoTxXOxxhoyP4WLdRqheXURumq3nq+uMaxd6NPfLzqJmnKpVQ@mail.gmail.com>
Subject: [PATCH] bpf: fix NULL name passed to snprintf() in iter_destroy_kfunc()
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

btf_name_by_offset() can return NULL, but iter_destroy_kfunc() passes
the result to snprintf() as a %s argument without checking it. With
W=1 and CONFIG_WERROR=y this breaks the build:

  kernel/bpf/pads.c:223:39: error: '%s' directive argument is null

Check the type lookup and the returned name, and return -ENOENT if
either is missing.

Fixes: d8ce9b3b2a37 ("bpf: Release iterators and dynptrs in landing pads")
Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 kernel/bpf/pads.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/pads.c b/kernel/bpf/pads.c
index b7cb5186fd8c..cee2a58f9c14 100644
--- a/kernel/bpf/pads.c
+++ b/kernel/bpf/pads.c
@@ -210,6 +210,7 @@ static s32 iter_destroy_kfunc(struct
bpf_verifier_env *env, const struct bpf_reg
 {
 	const struct btf *btf = iter->iter.btf;
 	const struct btf_type *t = btf_type_by_id(btf, iter->iter.btf_id);
+	const char *tname;
 	struct bpf_call_arg_meta meta;
 	char name[128];

@@ -220,7 +221,12 @@ static s32 iter_destroy_kfunc(struct
bpf_verifier_env *env, const struct bpf_reg
 			return -ENOENT;
 		*off = insn->off;
 	}
-	snprintf(name, sizeof(name), "%s_destroy", btf_name_by_offset(btf,
t->name_off));
+	if (!t)
+		return -ENOENT;
+	tname = btf_name_by_offset(btf, t->name_off);
+	if (!tname)
+		return -ENOENT;
+	snprintf(name, sizeof(name), "%s_destroy", tname);
 	return btf_find_by_name_kind(btf, name, BTF_KIND_FUNC);
 }

-- 
2.56.1
