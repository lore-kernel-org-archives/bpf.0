Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798275154;
	b=iFNHaqqa/8wZJnLxgKuqjgJQODhWpDARfwWovuEFj9gFgYKjb28vBqbj1gcTHtyIGdCv
	 Vek5yrdAr84+uGGG6nl7hSVe4EvnRQHbkrIUqvZ389T+acm9EmfradL5HPX+uE9RBduud
	 zRjLGVfgnwCZjBInUtkH7R1AGzwRM7enkJ1aH0/C0kLoYXgUuBnw9+deTAeLAmc7VIyNu
	 65D6CGPN8lY5sIElx7FVQfFc0AvbB542tzPwU0ePA/BBa3CzeXYr9zI4x7Ah/7dQKzmlv
	 pLTYZe8QMfSndSb70P8rNYZb28b1xH5ntcrT9+/k7IizbyWO5op+s4pCdLEQ15dV1uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vloxd/vadsqWhoM/1Ars7ey5kVQubxFmEN/hGvBgGmg=;
	b=eO7yV8TNSApL8/NzMZxdjma+oMMCABi7Xl6amH6RIq63+rSTqAPjG/IWIixbipKfV5cW
	 ZYOhCM4HywKno7sZz1zYacqXBhv7zU1UOAeX4aHxxhN47+ka6WCoZSOJIU/7nCUjAEcoi
	 ZIXV6Fn+QDqD2MZDdtNSh98geZ/7tS45elW6XN31LnS9214j7MTXwbnS6uaPZRLOfJn9Q
	 9DIiY3XPqAOl8aPTNASk+2ReiQpGVcqHeyr6kBgQt7HXAQ03lh8TTZPC3i6rE3LRSctsj
	 /4Y1M3YvjTEsLeZTPQlQCFNq2NN0Fx+z1iwJS7bmJGI2HRJ7aGKFqwbzFzkX69nw7BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QrSZZcjb;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B90606A33A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 08:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5B90606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QrSZZcjb
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bbfd658606so1793201a91.0
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 00:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798275152; x=1798879952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vloxd/vadsqWhoM/1Ars7ey5kVQubxFmEN/hGvBgGmg=;
        b=QrSZZcjb3PJw/nLZG4I3gR3+f1L0G+k+tnqpdh8cu73wXs8TzdmYToS6SAFxndXYwc
         aeZWQ2wI2SFu5FH+1jxPHV6XraFMEws+StSzPF/pcn9Fjg96VnU3ulFqKbt1v7jw+lNh
         v9MX2S3NkBIR12sh2Rjcdr+APXh/vUkL7kRlTsZ1qoYAez4JvJ2qwpVLqcMfY25bhILm
         WLL5bcK5PWWvvHy/K4y10w1U9T0AnDJ/c8kdxLKK72SP86h3/qYwJv7uhT8OVyhnwakv
         EC2WmAkLuPdwLDzx10PVBqXfp5zXgup6TWGGrgWaKrhJ7eq2YLoHByeG+ESuzSGG5Zem
         I2Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798275152; x=1798879952;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vloxd/vadsqWhoM/1Ars7ey5kVQubxFmEN/hGvBgGmg=;
        b=utRJwNS8EDY3cyITAzy0yjxkcd6RnnLsdIBtSxjMk+wM2Hsjfd4O4RQZplWwP2GhVp
         xxrLb9Vplo1L7VigUULXXvSn45YBdeKPGw/5eMWNPD80esQZ3cEtC2jq6Qx1HpyqmStp
         NP51OXtXBmOKTnKdvj+enKegSk5nLmexrf/mrF8ADU0VM1Hj/ympFd75NIaudFKnHXu9
         cK/pKLFLTMmIRWe9kqxc1BZD+SnOAdPsgeGohoDyvecWLL1clLeXI4PedECmDMPw7cTZ
         i6E8ew/vWkGU5dVXAPvl+Rn98tDE7XUgTNrGpAn5f+k8pGKE0sKZRjVSJkHHGzw7XtAs
         h35A==
X-Forwarded-Encrypted: i=1; AL+hErEx9gNXusK+znkMVmH5FQgDN9vLRaNY81lfu4rWDiElYvvbQ6YDoBQr01obCoqmKXJyqZ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbf14XbUvUN/U1761nE6A4GchaR+HXcgv0G3YjmuwYhm/0L8yr
	FAw2f5ISMmxJ+Nb3jdn1YoM9M8S2622I2WVRFES6HviRB3RexcqAEPLC
X-Gm-Gg: AZFdTZdmRP/tqrRtTv3zTId8hshTHqFj3KcE9cc+p0H36iPb25Mr8uMgb3BK0TvlRmc
	yIKG/loKwzSY+EPlp7JmVZKBBNV9XaGPp4DkxU1KNGOEbc2NwhRzxTQ/TLCEBlzwvKNgpbXvtUj
	IYudEtQigKVwmAtrpftPqdzvWBgdNJ3vZMYl8EBgGk1MTMf2Zjji4tQwJv88sRw12IL0yruDGYE
	gKnEzdB0Qe/j0gUsoVsrCyXMmsTtbcnq0KeM1XzRrZ32HAd3gs0qhnKHKoENbhae2iLY8FWetEt
	tCA7uL7VWknnmcJkpo5P7zeZLYgufOZ0N8qCKrZBZDXAHB8drhSX1PuaD+5IXEp8qzOoKeP8Xm/
	vWk0DttxQEEEF+LB2bV3PXbHvXenzkbOBLNp9j/eqhTZuKiYuvQnifX6lUgEXyS79S5NniAp8kU
	Wu3bl/jbBxPueiGrXHFlYhe7Fxj+GzWm11ygwqz3IvkoKUg82fMktFBnp1/0GXWsG/MFK7kom3R
	7UJAYgGYswWodlkgqliq+iODJxpFW5G0PyZqhY2sWzv3ucmsY57lAwwpzF+yjAmLOcaZ+dWiKcj
	pqdZutTs1sxmZpKcALxJU1mtmgUg2+hNaq+uHKWU709SEwwCqTT2t/EKvg4T1Hn+Wo4=
X-Received: by 2002:a17:90b:48c1:b0:3bb:7f37:afe4 with SMTP id 98e67ed59e1d1-3bbbb9d8712mr10861497a91.57.1798275152124;
        Sat, 26 Dec 2026 00:52:32 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm35495000a91.12.2026.12.26.00.52.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:52:31 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: John Fastabend <john.fastabend@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	bpf@vger.kernel.org
Subject: [PATCH bpf] bpf: fix BTF refcount leak in btf_record_dup()
Date: Sat, 26 Dec 2026 15:52:23 +0700
Message-Id: <20261226085223.201866-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

In btf_record_dup(), btf_get() is called for fields[i].kptr.btf before
try_module_get() for fields[i].kptr.module. If try_module_get() fails,
the error path jumps to free before new_rec->cnt is incremented, so
btf_record_free() only releases entries 0..i-1 and leaks the BTF
reference acquired for entry i.

Acquire the module reference with try_module_get() before calling
btf_get().

Fixes: 14a324f6a67e ("bpf: Wire up freeing of referenced kptr")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 kernel/bpf/syscall.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 53b4d5c840fc..a75a86d62c79 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -732,12 +732,12 @@ struct btf_record *btf_record_dup(const struct btf_record *rec)
 		case BPF_KPTR_REF:
 		case BPF_KPTR_PERCPU:
 		case BPF_UPTR:
-			if (btf_is_kernel(fields[i].kptr.btf))
-				btf_get(fields[i].kptr.btf);
 			if (fields[i].kptr.module && !try_module_get(fields[i].kptr.module)) {
 				ret = -ENXIO;
 				goto free;
 			}
+			if (btf_is_kernel(fields[i].kptr.btf))
+				btf_get(fields[i].kptr.btf);
 			break;
 		case BPF_LIST_HEAD:
 		case BPF_LIST_NODE:
-- 
2.25.1

