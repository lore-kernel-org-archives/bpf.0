Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796066436;
	b=VbDm1eNlvYKzS8GjM4ZX04IrKeSemasG3NrNtxTFUqcqkMfaja+XR+QvqUY5TCa/qjEt
	 JmjTqNHpdR3CfoaoxtfImNnnPznzyc0Vc2pC49qy0x9+vW7oGXQb8UiE1lbUs8r3Vnc6O
	 TR1qS7QlP24QVaN+lwkpjTGvm+j+//8mf6KrtmRpL8032onOWWyYyrx4BHFb14Jhv3LPV
	 REN/RDFD6TyTEBwFCMxyo3u89/Hw9wa2Zc6uyZns/ky4I3XRps72/oez+spw45q4att+5
	 jEnma9Fo8gwLseAZeOkjqmIMziXarhLzNh8NWAORSkkMXZS/HzQk+huOoV8DoYrvZEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Hhh8312VPXRNVlIzUlxtd7mx4IMGQU3qFPnBJvJV7NQ=;
	b=UXY0rOHEjQh3avUUo/Fl7isyGcNIOE2RVZC8OXU6gQVJgMXOtNATCldDg9stfYEVscHY
	 qdPpzYnUJsgHx4wNl8Y9D7RnDzktlJBf0PPaOYVMFuotHO27Jyi5C2nTi7zJm5AUmMNnP
	 19xdCiyv7Ybg0car/veNSb7n9ZDT/JIkr/GZprnCWALMOTkSOmUyDkxcZJe+9CA0EVf80
	 x6Z7YHyTa4Ayo+Ovrdn0DMZb7kpVtSBlB/zTSpu3x1/Qd3vNd5pWViRFvA8ZLG4/EHZPa
	 Buxvxyesx3avE6RzaHTuOJWfhWVatIRl+u6NfB7Z1ESLLGh6k6Di6N9+2H71HQ/JNog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MlpB9APd;
	arc=fail smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60A6606A320
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 19:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A60A6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MlpB9APd
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c51c294cef6so465090266b.3
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 11:20:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796066434; cv=none;
        d=google.com; s=arc-20260327;
        b=DCITbT3XwK2yXMH+V/VNsKZw2jwd6/CWX+hojqsui9oazfWIcHNq+WCHPawbzZ918M
         DCs7DJ7jQluOp5Ca6aMN7J5kt5Ui4betPa6m6IjaKY4PMW+edgZaAsGmOcyK9bLQFPvq
         lWrqbG+OhERZLRZ5eIrY/SPyvWHvZqYz79xBXUIFTG9zkJdjxm69C9mGOZL6zTRuou7n
         ba0Kb1W7gSZhMe262clUzIuxIfv044KIVK1TK9gcoclLrgAgXzo8/GWEBRbLSBYu8YW2
         PS0ENrE2SXHz+RZJKzcRW6LPrYlo7aAUmNMWI4r/kjUOJJZJTvUGJtQ9vA+WKjQARSkJ
         Show==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Hhh8312VPXRNVlIzUlxtd7mx4IMGQU3qFPnBJvJV7NQ=;
        fh=VosCx18ervxmYt091Z0lMnsJA9t4WJ4s65W6XYR30LE=;
        b=MFywIXxTq8whgfQ/T6ZlDxVCKCSPDO/7eZurg9S8rRW+xyTXpqon+Q1O6mjn9pA8aX
         kj30Qy79/0pjSm1uSuJVVxv602JmtmVJdkbXbqbbzHihrNxWJYd3AvEqERrBigRWNj7w
         L7eEED9tri8O7A8IhNagxjFfLF9AAXJqwpsPwallVZsQHkcubz01fXVyvrOmsnoQ7ctL
         pG7rpA1QAcS0kl012lDPr+NqXywx4E7wjy3wzBX5BIxkV5bSsmcWcGeLU0/+EDgb5h7k
         lLSjBpzgh8w6KeLh/p8oUAmGysCuPvv0qC0LzEtpleK4PEz+ZGCtGb1E7GQsm3szids4
         5waw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796066434; x=1796671234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hhh8312VPXRNVlIzUlxtd7mx4IMGQU3qFPnBJvJV7NQ=;
        b=MlpB9APdnN0GpK+4NNfOGJtcsEZE55HzqteBB4tUWX0550e2maQLQ+v2gOSVjdHXTt
         t9l9adyhx5YbD4Z+LTnsBVNiA814NCQXR8wtUQ2prVpmhnIROwJQ7oMRSUiYDbspGkn9
         VeE9snu+Otx437Y5HuRlLYZ23k3GqE6swPHX8QXlJDWZde6OmdGn3JWeZxOfOhZcdDzi
         Kpuj0GODe6d9jg99Owt1Jp+2h/4jTVMzZ7LhOw+45b8lcaeQr5bYoqtU8g2Kq6As5yXH
         wosm12nqC3XMpCSWS+1HwYzSA0ijx4+9cgIY/0tvc90esNi+/w3sg3MFnWLGSMnCAjyZ
         4Clg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066434; x=1796671234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hhh8312VPXRNVlIzUlxtd7mx4IMGQU3qFPnBJvJV7NQ=;
        b=C+AtdKwgKnaoECIbNr7fNxpCIySAZal0VvBuTDxlb62yqwAJGhwgsh9aizK/CpB5T9
         pX50wnfeXfrny+D+r24cZV4MN5ljtVECIBTOI/hd6iSa2l+wicptGH/sY/xB8Ga0D322
         ZMb4nAxNNFbBj90QyZXZimcG4EzA5aATzYRXLqDP6Un08fUAqBDgYORXLhRnZjPlIiAl
         YrHg3CalcMjTs1pQX/WfnHASej0vUZ6SNqS1tJd4eGUkJQXv+6X1nyBvnoiQl4bTEez6
         V+Vxm+eod63i2/iDnVn02VTOXt/Nj9BxnDZbNqdso9WR24WA8m/ElaxDXho/Mbu0cB5G
         CUdQ==
X-Forwarded-Encrypted: i=1; AL+hErGCuoyOiJXbmikr904EbT4MeuEb6zjMOFbHMDSvvBKVlr9UR/CSwD8MrRg35mPphq1u0I0=@vger.kernel.org
X-Gm-Message-State: APuU4Z817pzft8BRKxGq5Aee0bFtty2zz//8BZIM8xiK/1aYMZ40Qg7E
	i70FsN20M0aOG3V0cBaKsuvJ0bctlC8ZFxFuXQLNuY2Gw3L0ebzgx0Lcf9nsuSR03QscFHrll7C
	96BEehjh5B0c/ZEWAE0OWlb2E38bF5dHa0OmOjIBp
X-Gm-Gg: AZFdTZdQJHTyzm33lVTqv0Ii4iU7BFgvkxkLrFJNOs8z3RwhPxk4Djy6ZFhWVZ7IRCT
	hLZNXruxojXbRJhqhRq77LH4VC+P5lyir8+Qf/hTOjDJ54F2t15DX7EnwjlS4VEp4MK2z3u9loF
	CBOdvA63nyMaiR1W7aZ46yjfs1HTj90ToaCpiiNYbRhJVo6Bclcfa2to02f6BYL8A646WPdLuYF
	iF9ykY+aaICiyjX31yFb0AODzEPbrcVwurkYEf39syby+ih9zKeFZbyFJFmRoisJ4QhnvFHseW9
	CYA5F8fQylPlgiiToEtWUfFkJUGZDjevzKxRTGc4u3giFYHRUPHJvygkXyN/o1/+iMXMcxeiZQe
	NaOSg4szEh41DoyTZgK7wSytN2XfE3HnvZAl58cGM6pUnALC9N2V8et/Jk9E=
X-Received: by 2002:a17:906:240e:b0:c4c:eb17:3da with SMTP id
 a640c23a62f3a-c513ab09d39mr1811032566b.22.1796066433327; Mon, 30 Nov 2026
 11:20:33 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106-lskel-struct-ops-v1-0-a4486ffc79cb@google.com>
 <f5a22a46-0fd8-4739-bf11-a20e0b3a443b@linux.dev> <DMR088J2OR6L.9TOD4IDBHTZ8@gmail.com>
 <CAGn_ityW5Z+JEcTL9wKnQOgLXhjXxC357Q=h95AgR9xP+pcmjA@mail.gmail.com>
 <CA+OvW8ZADPDZJYURT+a2kwvWcsgdJvzP5Q9sJuvXnnL2kgZ2dQ@mail.gmail.com>
 <aw29CkSnTXrly6az@gmail.com> <DN8R5S3LNSEC.3PYC9L01LXHW9@gmail.com>
In-Reply-To: <DN8R5S3LNSEC.3PYC9L01LXHW9@gmail.com>
From: Sid Nayyar <sidnayyar@google.com>
Date: Mon, 30 Nov 2026 19:20:21 +0000
X-Gm-Features: Aa3M54qmPh_FZVcLziBFkIXlNvDSnWkj90ms-X4HyXuPnc58ZhrwpImeSiZtfEw
Message-ID: <CA+OvW8YZ5pHx9Q0sQEskjDVO6M7ArGyVtj4NmHarJpteC69=Jg@mail.gmail.com>
Subject: Re: [PATCH RFC bpf-next 0/7] bpf: Support struct_ops in light skeletons
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Mahe Tardy <mahe.tardy@gmail.com>, Anton Protopopov <aspsk2@gmail.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Daniel Borkmann <daniel@iogearbox.net>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Quentin Monnet <qmo@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Giuliano Procida <gprocida@google.com>, 
	Neill Kapron <nkapron@google.com>, =?UTF-8?Q?Thi=C3=A9baud_Weksteen?= <tweek@google.com>, 
	Maxime Ripard <mripard@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 6:21=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Mon Nov 30, 2026 at 6:14 PM UTC, Mahe Tardy wrote:
> >
> > Hey Sid, I'm working with Anton and we are interested into merging this
> > to have this for 7.5 eventually. We've been following this and since
> > it's been something like 20 days, would that help if we re-send this
> > patch set with Alexei's proposal. Thanks!
>
> Pls send it asap, since I was about to do it myself as well.
>

Apologies for keeping everyone waiting, I will send out the updated
patch series in the next few hours. I was held up with other work, so
I couldn't finish testing the patch series earlier.

Regards,
Sid
