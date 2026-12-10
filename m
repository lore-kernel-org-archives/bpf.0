Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796867809;
	b=dB3/lmHmAYcUZ3TYKhf9aRy6Q7NP0a+qr14OaSCHoyFk2uARaGbElFTnUOx3UGggbYVN
	 Ncso7UC2kEaw5SA0HJDKiiJGoMhWiJ0nGrFiaFnAqXhFq/r5EQuWVgGL4Q5likQTMDhL8
	 LcejV3Cn6pv4VX9q4eykZ7UNYGdt6eLqdMqVQ7vl4n6Nl9RHLoaKs48I/gcTMSVJPTZ1B
	 QV9Xpfs9m0rVpJ9gaGx41PgEtYk/WlqlINysXjpLGQU5EY1t8uiAjovuBzL+G6SycMusb
	 hFjb+qCMOleOGBDtWb/VAyW0ddTRDTDbLdyCn20us2xz+OW+LipvnVknKzERvcg5geg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
	b=hywxyuAYJe3yqiOlJMSXrZHO66f1JFRYbRkXJ0m5/6VULogvCu9a1sT7cJhSIPjggiHM
	 GOd/RJ9bbgiDWlo7pXmvEnmInTm9+hr53dD1cPeV8n0dRdA6EROv9/C+slhBWcGxdst0H
	 6aD+xg8obij4V8lIOp1H8OSIgjuodKAJXcU5ksvxANFgE84R+VmmDVg2qWIC75IgZOWoM
	 8VUwYOgxTnoKzqvpp8EeFQ0nELVjtqo1YD0SS1AIjOLw2S2QdaZfzlBjBH8sATbCb6XI0
	 YLaZunH2WFb25AMtClm5hi3I7Qb0dIDHpGoIXzEJ7u78U4fkN1VOlQd1p3KPP90IkqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hfxHeNWE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF40606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 01:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF40606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hfxHeNWE
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5336a723adso199723766b.2
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 17:56:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796867807; cv=none;
        d=google.com; s=arc-20260327;
        b=EKVs06MT0I4XjfYpWLFCyzrWXWhdarxe5L99iMpeq6CJw9fqulECfBNeU+zJ3dsHZ2
         DHZWFItG7Ng+jm9+lnirfKp3XMUu1iBt0eby+d2CJRMB1FUhw4khy+BJRRJQg4HuOhpW
         KQj7dMhn+lhAIzvDAW5thWJI8tSqHgxznFoC6W2Q0JQTbcq9xGFMhZmNN9TGFkOIEMPk
         PRq6ZB/hw78s/gIOLFvVEXamo1mkSLYGoBStGhDovtFkVwmuBkq87hgMVl68WZTpmKMl
         EVEvcAdPjziCPUcR8uh4l14Ch+8QY2+GLDXeEVJN/oQHA6MMFy6smDQwcoKwGWZOo/Ye
         LQcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
        fh=EUaywQ6k4rHwxKW0JxJPaTEMW3igQzm/taCYW9TyI/Y=;
        b=E/8OdURhv3OCOZ3gbzemLsLHwuqvJvbSZCAqcwhUPOoRLAn8LQPilVq84mQpteXMtY
         JEfQWH2BJ+LnBk6xnd8e51KPjlOWac+zrTSHYlr6uhNUDzv1R/nNXSiuDhji5PkMzYgK
         vjzHgGwSTlCVaM65glwl9jfat8Xb6pO+LKW0BKg/vP0zn6IwmA+18LriDTbxBoyg9hC9
         MKSUc6VLqvDJv3XVyRS9VwXyP7geZFM76NHNiC74PFjHCwkFLEEb6echymYgMI2RBpEc
         sKeMNlPA8A7mFG8bAwS2+LLojw3xqfELKNzLrv8AccVFd/GCiKR5ndIM/LbR971YT0ju
         IR/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796867807; x=1797472607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
        b=hfxHeNWExUs4PCfCEU2TuCarmRZ3R6efmFd1kvI5Szh4Y+xmd/IGwEgDF9/nJTYivN
         D6QDsQjqk0Q21dzdj/XHDPQysBRbouvgtt2mqm2fGaQ8aZCVRRYFcf9VMlKRwiChriQI
         sFrMYUmH/d5frPlM0huBSztkXdzY/RdbvYwgntKDb2stcCi/LuXYt6+pFdzerWWGKbyR
         p87zBk6x+UcGWCeUaE8QpR7vIv2XHzbe1A1Ecea5b0fTZ0OpVZWCq4c/5bIQGY0K/V1J
         TmswIp/e0PmWMbzuQaeHxJX2VLNyResO1Z0We5dCQtAbW3tYEugyedytk56EQC0Phrvx
         aHnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867807; x=1797472607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
        b=mfZbrt6+90M8hUgjOTXLVAqs/stJ/fDWjRd3E3iaR6q9jL+O70B0atoi2HsKMaCOcw
         b6nzBAPDI25g9b+mrlICNOLoi0KAg8cdt0OK7XuFDwCXx1/KWdguBe4raNqvy9CVKeIy
         aLzcRKs/4btdAm4whif16sKkzCFeq5O1yMpa4+lhBET2FNOFqoHLJin2OdTB8wM0Rmi4
         AUDSl1c9uLYoFygPAObnqoPFhkjUoizM2IYGWvNCbbeenWqSogycD4Lw/z9dQsz2kZ6j
         Mx+u5mGeAsOiDzJ7ojZt4txDyik6XMHKwaHazRmu7AqRd9UQk4cVawGHoR5r6318HBlD
         IIsA==
X-Forwarded-Encrypted: i=1; AL+hErEbGbsDloutSWNUTKAP4pCpadKofpq0v73BluhhK1Qkyfhk1KvxkMh1faP0WYqG/kxXQWo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+SXUkmZZOkgFFbN3nDLHzuz3djDqQZxrdTCuLvXZUVEPeWc//
	6L7QR4ESTqL1CkCMTyCf1VmvP3UxGcfcECYsBjKOPnRuj3lwvOd0iAEuD/KNy8/wInYqdRCHpgx
	hp+T0PezClTyrc+udJQ/KeUPAvILpB2sxJl31UqcQ
X-Gm-Gg: AZFdTZcJh3wW1GJSldg6fLVDmq1xTBBu7kr70nNgfVTiQM26nxVSfdgQ1upJc7RZYs2
	pJXtF+PZsccbV1fYY5tOpbGOq9mKjVYTqS+pRmPgE7i6yRc9DNw+1rjJMuiGavy0U2faONuvvtT
	QljK5WQWUVGFnBzfzHW97E9rEzbtf5lEqoFpzV68KCe5yShlLNkqxghrSLuVBgtx4zaQVUnrCET
	82DhzzQ3bCgKTPXvxY3FhTeSy2nJ60dX7dYeXZ8eBQb2doY9gHvEZjVJAUA//h8crdTQqe02oGk
	GrdGaSXJ9ZqkSp9F8dvZanBcvP23LToZRLdS1fA4XOVe8Wv9nlMITYE1e6AFfzjeqImRitlrDnu
	5VeJ+5abZ4GHsh8xU9QNvcx574YNyDYq093a+4EC8RibZLAis5c9Tt7i2K0fq+r9b/f/aejiwHS
	4t9kPp2XqS/tpMkYVS
X-Received: by 2002:a17:907:7f88:b0:c55:8f9e:ad15 with SMTP id
 a640c23a62f3a-c5596609b62mr337813266b.43.1796867806625; Wed, 09 Dec 2026
 17:56:46 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com> <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
In-Reply-To: <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
From: Samuel Wu <wusamuel@google.com>
Date: Wed, 9 Dec 2026 17:56:35 -0800
X-Gm-Features: Aa3M54o03mR4tWuSfpG35gf3DM_U-cTnHbvEXzLuVekVhkqQiK8C0sYTxmyKBnI
Message-ID: <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>, Christian Brauner <brauner@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, david.laight.linux@gmail.com, 
	pmladek@suse.com, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:59=E2=80=AFPM Andrii Nakryiko
<andrii.nakryiko@gmail.com> wrote:
>
> On Tue, Dec 1, 2026 at 4:15=E2=80=AFPM Samuel Wu <wusamuel@google.com> wr=
ote:
> > 1. libbpf typeless ksym (8CPU Cuttlefish VM, BPF):
> >    Metric                      Text parse  KALLSYMS_QUERY   Change
> >    --------------------------  ----------  ---------------  -----------=
-
> >    Resolve 11 typeless ksyms   152.6 ms    4.41 ms          ~35x
> >
> > 2. Perfetto symbolization (8CPU x86-64 VM, 175k-line):
> >    Metric                      Text parse  KALLSYMS_QUERY   Change
> >    --------------------------  ----------  ---------------  -------
> >    Init                        131.0 ms    0.04 ms          ~3000x
> >    50k symbolizations          28.6 ms     3.5 ms           ~8x
> >    traced_probes VmRSS         15.0 MB     4.5 MB           -70%
> >    traced_probes VmHWM         23.7 MB     4.5 MB           -81%
> >
>
> The series looks good to me and numbers are pretty great, looking
> forward to be able to use this everywhere.
>
> Not sure which tree this ought to go through, though?
>
> Either way, for the series:
>
> Acked-by: Andrii Nakryiko <andrii@kernel.org>

Thanks Andrii!

Since patches 3, 7, 9, and 10 touch bpf, routing them through bpf-next
seems natural.

Christian, Andrew: with Reviewed-by from Randy on patch 1 and Petr on
patch 2, would you be okay with the remaining non-bpf patches (patches
4-6, 8; fs.h, kallsyms.c, selftests/proc) going through bpf-next with
your ack?

--Sam
