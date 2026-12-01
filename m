Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796093830;
	b=0Smzh8XQ6Kp4tbeWldGwWN92ax1W7UODdyGTYlPRD4G6NMmOVLedssqZVO7TQgKMFCls
	 4YLklbY2TPoOr5DlanKva7zaswAg1ILNVGjx3MVp+1NcEYPQvcyshoJ1HrnnsJ7NdAizr
	 YsOdFV+AWhE7anP40PodfL1/QPsZ2hwb5+QVWsHT+ClPXOCL67m6AgoiASBj+xODxCDEU
	 ur6WnmPP0bGPQ8Jyv+hFTI3fsnYNLRs8bv8vKVxGMySPgs24H5jYaijPsZWzcihjA72B+
	 9rFExeafHuAt1ReKDXZDAZeZMSAwlLF64RYCoGPSThCTmSXht2NxXFxBZXpgbnSsi1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=doR3v1aR8qdLcspSbr+mWAizDo7OWmoPaRZ+X7UkHLU=;
	b=X3RI8wrNxWswON9nR2rqhIcpd1DtGjA4vovB2t7NjmB9ePtkX/MKhCTnq2ghBBf64pBa
	 H3Bn1pCgiIK9KNRNlXmYrBxQkMPLRK0JXcky3XbP6MFXlIH3S53xpePTNpjFU27b1CGLV
	 s+SdQOba/Ew+MlXan7Jg9LLSzScE5M6NzMeN5N+lW4MZDXvzEEyrgJj8cF4g62twCed9P
	 mPY/92YrfGeIVhEzzG3SGhWiD4l0LiIJkajwIDQjUt0PDfaRmyb8R7E4Mj+fP+1QFnkUx
	 WkGvW7hpcHQ5NUAnbROTppghvByG9KZhkTx9euuD4wPlZzw3qD7U0KTh6MnIbzFEVGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNphWPz2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B48606A32E
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 02:57:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43B48606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNphWPz2
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c14f3dab66so10772014e87.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 18:57:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796093828; cv=none;
        d=google.com; s=arc-20260327;
        b=kSL0QmU3AFU9alXCaFB/9fhEZXCa3o7zmsif4ZH/7TlME1cUHbOPLRf0QwOtwRz3/h
         RRkrNudisruo7PdWV6YjDfI5YWqsvwkczoFSnv1dzcoymvXnH+LwdxZgjZrGHQNCQCqr
         rXsz9OUk8FSnIV4vo/6BZVnewhiBNSP74sFoE+vt/RDijMwcKKDTQvfp8RzSzLT/D3h/
         VL6wSPwRUsI7+QT1cOyFkcJS6VRQ6Iq03nEIHj+AZtTD+4bo5X3whecD4pntcW5I30g5
         rijGSc7GkXarP0tDFeVafM5ukiRPE7ztTlo9Gog98SeVmhPmwE+H1R5TKxgb7DV9UJs5
         GNOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=doR3v1aR8qdLcspSbr+mWAizDo7OWmoPaRZ+X7UkHLU=;
        fh=8nfILB5aoYv4rH73dzUtPcm32vuayJQuUi6lDyINeE8=;
        b=C3jd5SBOcXbwrqpoImPx/tCeqmsQ71mMgH8+Xg1JUQHuSkfNWdzERmNEPTmm9i+JhB
         mHHBY/vYGyD5GU8bzeJFwFtoiRCegDAk94c1gZCDEKBrUlnXZozRCuCqNANikPQ+1Uwm
         5yNNy3DU8TS8nDPbWeQtW7CVxhCF1zwmfN2sEiT1WzPryqLNKG7FbeJGW+MPedBsGSQs
         fR0SkiVu+yIERSi9vZXytSyS5XAA/qGhon73zrxacuyQZYFlUP8TglQCpzxCNVc4+/o/
         eEKdQv7HOgMSgNAo8J2rj1dSzxNsEUVnoYJ9J+bH3Ho/Q2KSXii23CKSjpJLGXn6EFqg
         YnAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796093828; x=1796698628; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=doR3v1aR8qdLcspSbr+mWAizDo7OWmoPaRZ+X7UkHLU=;
        b=wNphWPz2XnUQqGH8jqSo/tXud0bU1sjTgemU9vylfL/TrD0dKxb9jxVT/aa/8h0M9c
         zwjHykebNgHwotyFxM11HmnfddfzspQFtfAyM20URSrWl8ls7txYdlvvJdkomH7qPey9
         6WBViEqi7dUOOVnH5J4YL7bJRr9+Ru0+DmFii1c1iw/+mwCZFwGDRFMLgbNIpEiqN8rM
         QwCHZpNhA8KBbdBVex7upDXooqux04rbCY0K7WzZ4dty9lMeEAwgKA2ZRDj9aM882dBA
         lEWr4om6Bo3jsc7nwFw6CkYeR701MVePrgnyx8ZDIO9J08D05G93AdObthxe5I2hMGp1
         /7Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093828; x=1796698628;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=doR3v1aR8qdLcspSbr+mWAizDo7OWmoPaRZ+X7UkHLU=;
        b=kbP7YCtj3F3W1wpJS6qyNd4fDnMP4XapAQCCUQazVtSTxTAEUIb2e9TiY57i38pgXh
         gXVPowSxwF0vNm86Gdr6nWSbr4iXGc3mLc7bAEmGjlBoJnu3wYTZWvLlURHxJRCuScPZ
         gtk0HgvqyQLyDDVzVcw6/BC8/n4isqAzGGdOrmYTIX9tB0jmgkUH4yvo9mD95M8ZBQc1
         t70Ed9c6ftTZnB5IswnmWHoQO66Wkn2ENHERFhwUbEi7qqIHIM/Zg0iVu1vRSmmLHTmz
         ymRgXTZrm3hzF7Eghx4gQ5HuddTME6uhGGjJgIeJNR6vGb7wTxqH192KhHdux/Rbmz/N
         LuJg==
X-Forwarded-Encrypted: i=1; AL+hErGYqoEq6cHt6DwLNt7kGu5JQ+/tiNRXx2AXWy/ST6rtZZ49HSCHyiijs2xnWcZ9sdMFETA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8taI70PJ7fCi1KSfCX8igh91tb7TNGRzRkKPXs3wAUI3JGlLIN
	wISwQgWd+a7Gn40zCKxioIyogMfVgulNBJUk8p1/+jOnIR91H+kJ5fLPXW++YjOFEnkaoVRIR23
	98SIHBeb48x42dsx/zIE3XVI6eor6ofA=
X-Gm-Gg: AZFdTZc5SuoDpo4VqxLF77oVkwE4RGig6Fs5D3u1mgg+tx8wEH6O8PuASzsQvABhbHY
	MGHRfc7uOfU3zY/etH6ol6N61XSaQAYG576bhhmFaIxsKzRQ2Rymbjo6em+bVVpRMcEjM+j8Zjz
	97Ww5cjw8AcpxfPYsVL5fosdd+KEFetlBPIMYGA0A3OVSrV1agWSitmUA7UA873At8atGeq/AtI
	yQ7+Z4rA0NbRFC8WYdLqm5V+LdSTENYXRQjFEMfhlyU9UAl9EV7faWJU6iVrh8fKYiRygA2J0c5
	VNipseRVYrlEksajEmwLtiCE093cptv6KCWrBEK7yK5wVa67SSKHdP6Z1v9XJbYLxWHcuX1Vk/T
	7SuaS8aFCx0sOOKer9qX8e67J6z+GiZOFNubmMSf0dS2wiKZf/X9NI7QrJselhZmA8HmndX2eG+
	X1/72OE3GDL7jR96oRrlDSVKrlrOcArsvt8rhw2T9myY8yqt9ffe0=
X-Received: by 2002:a05:6512:158b:b0:5c1:5b12:1f87 with SMTP id
 2adb3069b0e04-5c1bc8f4c81mr9211473e87.26.1796093828181; Mon, 30 Nov 2026
 18:57:08 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129111056.11124-1-kerneljasonxing@gmail.com>
 <20261129111056.11124-3-kerneljasonxing@gmail.com> <87tskyyu3b.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87tskyyu3b.fsf@all.your.base.are.belong.to.us>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Tue, 1 Dec 2026 10:56:30 +0800
X-Gm-Features: Aa3M54rDOen2bcR2ZqCHNOyOjXX7ps1WGDsKWIreZ51ziqr3q_Ugd1UFcUJ130w
Message-ID: <CAL+tcoDPcWeawPzgRpKepGLa5d8-CXtPRkKED4-yUXTzHKtvkw@mail.gmail.com>
Subject: Re: [PATCH net v3 2/2] xsk: fill in header offsets for TX checksum offload
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: willemb@google.com, magnus.karlsson@intel.com, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	netdev@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:53=E2=80=AFAM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.=
org> wrote:
...
> > +     skb->protocol =3D eth->h_proto;
> > +     skb_set_network_header(skb, nhoff);
> > +     skb_set_transport_header(skb, skb_checksum_start_offset(skb));
>
> I think you can drop skb_set_transport_header(). The core does it in
> validate_xmit_skb().

Actually, no. validate_xmit_skb() calls
netif_skb_features()->ice_features_check()->skb_network_header_len()
(which uses transport_header to compute) first, then
skb_set_transport_header(). So if we remove this one, ICE driver will
run into trouble.

While trying to fix this bug, I found the contract between the core
stack and drivers is a bit hard to read. There are so many cases to
consider carefully before getting my hands on it.

Thanks,
Jason
