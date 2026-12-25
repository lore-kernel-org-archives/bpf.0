Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798210225;
	b=nShJ+SDeZElojjo9xXbAxL5mZ4KEXsTPNPOhcfkAVqEp5uy+e2k3cFGtnDIS0y+AAhfg
	 /2SZdsH2l8EH0DUsUNbL/lZIrtGBsNyIJsL7286UnWTwRYFRhWSnxFiG3scHh+X7Laj/n
	 ZACeyl6pgXtaKb0TU/cRoVgywOy2ddoLJe8IQoWez5ToJuuOhZ/GpV0o3uN96CDnoRDyE
	 Btdl2HCGWqSE2bk6jP6ummvlnl8hiKaCrUNTnW/eo9cPXfanpVBduL3tn8vOgkI3ATVTV
	 AmJ4pSP5zbHnR2SFVJ/CgPTZ04BVNe0IcNCHJ4l9C69Fl21Xllr3+70OoJ7aoFPYJWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798210225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P7onw8/TaygktrqTeCluS9/DGhHE5fWn9V1Vs7ramLU=;
	b=hGIFIiZya/Qy6vGMeqa6EKg31p0tEUGBA6PocdTHKl4LI65lVmur0BwzU/lYatrsWT9j
	 m8J5AmJeYiILypUvF3BdjQtzN7PNVlqT3MSVEt4ZfGnzuH3g4oJZ5tGKjw3Ut/UmWtVxw
	 7TM777Wv0gChZrbW0yweVS/rakgWeEfwciu/AnZaEUUG0V5CJQnS4o9g29agdS8wg0ZSE
	 uQjP4zo7DCHekTwC00HUpUOXn/vAjv9kIYhGEob3ngM7H0j4ekRn1lzv2WHJuBZwu/mja
	 1KzHFHXSwOT6y3WP2cpeRC9oe5fhWO25m8E8xeYAKvNn9YlstIQLi3jEvWnGnRwGcLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=ttgr25mX;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C682606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 14:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C682606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=ttgr25mX
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso3182867f8f.1
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 06:50:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798210224; x=1798815024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P7onw8/TaygktrqTeCluS9/DGhHE5fWn9V1Vs7ramLU=;
        b=ttgr25mXqrF6o8aBg2ys+11yA2suyGcgtL5gHGDK9yEVIkwZOqytITdnoyZfgPgpWJ
         mGcbco7nLt9AP4jRbYh5FuXvNJ4heSyXMB4CZnKlMLLXAxQNHSYrc8TFtjVR4vhY/yLh
         6nov+WP48qfr0vvcRc+dFCU4psS/93FlqRCWOx0NiDtnC7Cqbn7VJ+jHWDb+iLZds+/A
         P00mIuT4XccslALy95WFdlCp6Yjrl7DOHqBfxaLLUI4SO8N3AUFY+HVXXtY/PKXlemaD
         AsuXIJYSbtE28UYnNFmC2xtyb2m93P6FSorh4fdwjyxRHRIWLTRjLrBnGqwLYpXJqgzh
         KhPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798210224; x=1798815024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P7onw8/TaygktrqTeCluS9/DGhHE5fWn9V1Vs7ramLU=;
        b=z2x9geNYIXv8Ld8TGv/7acuwgo9/oWdspw8qG8qetkZNz2/nwyc9lTSDgZfcDLg3s2
         1UmTN1qiq+QD2AxgnhS02ARD/WhVtrxg2CedFXfZ8ir9gaY6Xf+hpwEKkQUyK2pqES8X
         dz/+SucDH7UWTDen/fVzx8dnL4Cnt+qLDXDXQhcr0wXwPZ+VoqRgtkewOBwxcdfGL9uN
         XCntDtRq66PBB3Ii/Cjzlte+A8qrkfXQKojRLuAZYuRoY6Hf5/4MvV8tZiLgtIwQyMMr
         2xqowuEJgUrhHWkZa/k0k9XjxjnS7QQQFiRK2bzVKiQic5Ol3v9E0/nOq6pUgbaEhOFi
         a1eQ==
X-Gm-Message-State: AB4q+uFaZNqo1/8cOMDH0gNbdM5DP81c9Acysp4vQuWMrlcNwOXe3F2r
	UFtIPjvpp5GfW3BtCCG8fXh5Y7HbsKV+Y+rR/k0rp1GKsJuuI7ezeI3rJoZonN5m0OEu
X-Gm-Gg: AZFdTZdgGZzmqh4/5Blv5o32DeMe+Nxzs4TuIaZh3CWUgQroTUG3TK1P9n9CIMlgnHO
	QuwnBXXq3ScEvOCFYJil5LtWiS/MifbnOBHEjRgTusmkkqKiUHE+gxPklf8mNqbsiDcOdowt+nN
	tAFqphaG47Ey628PGBn0c+7O8qvHstWXSP1wIFk4U/PatX0iCaFhGzO5jBgV/5nKaO8poJ0Bp8Z
	AK1dNopOlTFHBblLDbBd7XtWf8/v7CseTEmQ7DyEcJspBqgR58HUG5j91m7B33Jx7P9GNh+1SjR
	Qi72CtvF4muSMElSSMHYjmc/hB49Er7eHSi1qnlW0xDv5bt+54AgDD+HG2MN1oo2HLRxrh3+MES
	eyCZ5LVFdiFx0mHvmDP9X+TY9MjJpGiE16yCOg0LnJwIFRCO7LAu/SDTcYttMjLxykE8EtCg3cJ
	Y9o7jFp9WLBk2HjodrESk4qpWuac+aKWHXAEF9eu1JhRzQBMDW5csKdqfsbM51SM9I1t5g+mzBq
	FZEfvA9jNpU/Qz2XJhLJ9+y3NNQ0/uyhEqqIcGfS2doUQ0qrCeuciPZdnvpj/oGJESWkDSoyBhT
	uhz73DwGdkNFoM+u/WtKlAE9dEo1fw02Z5kAWFU0NuQBqEdGYl96BIEaHB5QeiSvffpyN3FwrWd
	YARcIjY6i5CId9uktoXp6vdD9Fr6N5T7CL8yvuDknPZV70L6QlX9qbq+S400Wreux/FeH04WLKB
	5VxV7CcDb5lbHek7wou39PHxnEzz1npaBwqpmJPQBuRWRfAWYxulA8Mi5d+i2EBt5EXsnGfydbd
	pdk96Y=
X-Received: by 2002:a05:6000:2285:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4effe8c38e0mr18938111f8f.11.1798210223811;
        Fri, 25 Dec 2026 06:50:23 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee7bsm23700999f8f.8.2026.12.25.06.50.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:50:23 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next 08/15] bpf: Keep the difference of two pointers into one object
Date: Fri, 25 Dec 2026 15:50:22 +0100
Message-ID: <20261225145022.27189-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288277@kernel.org>
References: <20261225130949.55536-1-sebastian@sebastiandrazsky.com> <20261225130949.55536-9-sebastian@sebastiandrazsky.com> <sashiko-outbox-288277@kernel.org>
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

On Fri, 25 Dec 2026, sashiko-bot@kernel.org wrote:
> Does this early return drop dst->pkt_min_len when falls is true?

Yes. A loop over the metadata that bpf-next loads was refused because of
it. v2 keeps pkt_min_len there. The new selftest is meta_start.

> Does comparing top->trip against top->loop->peel_cnt + 16 lose the 16-trip
> grace period during peel-expansion passes?

Yes. peeled_cnt would not be enough: trips that widen only a number use up
the 16 trips too, before the first range falls. v2 does not compare trips.
It counts the joins that made a range smaller, and gives up after 16 of
these. The new selftest is meta_late.

> Can passing BPF_REG_FP to bpf_xreg_in_data_deps() miss rX -= r10?

Yes. It refused nothing that loaded before, but "rX -= r10" got no equation
where the same program with a copy of r10 did. v2 asks only for rX: the insn
overwrites it, so in front of the insn it is needed only for the result.
The new selftest is sub_fp.

> Should pkt_range_falls() check pkt_has_bytes_left() before calling
> pkt_bytes_left()?

The subtraction can wrap, so v2 returns early if one of the ranges is
negative. I found no program where that changes the result.
pkt_has_bytes_left() also tests the offset. With it, the range of a pointer
at a large offset would get smaller trip by trip again.
