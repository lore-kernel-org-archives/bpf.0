Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128977;
	b=Wy0Ojj64gt7SA4DN0GxDy9lWS91v7eTTG0rC1ZvmfO4ljMxI/upUR7H9g1gvJ5dB2CMm
	 WM3EEPq55rkYyd3N3R4R4xHAiwYyf3zNtgzFBWgNbbhqWWt27TeHjVWxV+6kRNsDuOp/z
	 kG1i0G+nSVH9YOJPKk2dcpU7u8N59U5dBoZxfZB1gg88ZAWxaAQa+HIrQzTkqfFCiPWUM
	 5lLNN0Bonu7PkcuMdkVvNQ13Cpsn3/62Fw2dZkUM5Ue3OG41nXNXeEPXDgeN1kOW+m8+O
	 Pur652zamZo1KTo6hRZOxbwlZlJggt5Smuihf6tfqaDQmH3kMEzDMv5NX8R0swVR2NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128977;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GGKrUl4cbD3b2ZcRV/dhL1QdeCzwmFTAdy6yGA/VWYg=;
	b=nHssMmRa7KL+p53OQ9/aAAYgSlAb3LD05Eh/a+Wf1Jwdpu042OzrQDJAl0IStK8YYbfx
	 REoIsHia/jsL9VafRySpES94lL/U8vj6xlE0yUXDRy4JGT/81tDvfwqbW0Sml2b9RNhPx
	 M11dmsYBCrWTV7wCLLjO9H4UA11Cdh8ufy/LZ3oU1/UWztJMIRE2g1QNW+t+I7fXzVO9J
	 ON+z49GqX9pu2sHPv+x5EJZb2r0Spbq8Nk0ldkTf9TfxcS9qwOdlCcJTfYcvCHMLo1cZ9
	 NJXshMSvU9RgpO4vzIjhA748g0vWUH/sOGRqMJy1QZJBZpFkBJZ8QKaQhBUD7lVHxuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksGZiFHm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D5E606A32F
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 02:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksGZiFHm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4AFA1F00936;
	Sun, 13 Dec 2026 02:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797128976;
	bh=GGKrUl4cbD3b2ZcRV/dhL1QdeCzwmFTAdy6yGA/VWYg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ksGZiFHmMEGKaJw0dj6WObt+fDbqzTAZMvaJzgH/WqwRZ0sTJl1Fz092h8pKidup4
	 McyNxF7VOy9JxFlv9xQxv5dWE8vdZoaPF8Dx2mTQdnO7XynX8FF5rSxxA3Ecg6SBTp
	 +KAEh4BiuzFZ7wP8HLUpVCMgm/a96ICmriz5KFKncAydl4ybaGZzVCo2I8JDN8CnGI
	 CN42AP+CYn2qHZ5Gu3m0y4zgDG7kFuptSNRC0by4/OzejMCkNUoUIygPESjF7jkeBB
	 JqHw6ElW8WrKZS93Zug4QPDvZ5DDXNqShTdH5emFtfFpj8uQOH5HFFAGMjAOgPF0jb
	 w5w1WivUOVnIg==
Message-ID: <sashiko-outbox-266227@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4 6/9] net: skbuff, skmsg, strparser: reject
 unreadable frags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Octavian Purdila" <tavip@google.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <a6163c52c7d179697f5159f68dccc42fa455dd90.1797037761.git.tavip@google.com>
References: <cover.1797037761.git.tavip@google.com>
 <a6163c52c7d179697f5159f68dccc42fa455dd90.1797037761.git.tavip@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 02:29:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] skmsg: dead skb_frags_readable() check in
  sk_psock_skb_ingress_enqueue()
--

commit 54809adcbc5452cf4567705747a38d2b24085921
Author: Octavian Purdila <tavip@google.com>

net: skbuff, skmsg, strparser: reject unreadable frags

This commit rejects skbs with unreadable fragments in __skb_to_sgvec(),
__skb_send_sock(), sk_psock_skb_ingress_enqueue(), strp_recv(), and
skb_try_coalesce().

> diff --git a/net/core/skmsg.c b/net/core/skmsg.c
> index 4089901a95812..9818f1703c267 100644
> --- a/net/core/skmsg.c
> +++ b/net/core/skmsg.c
> @@ -554,16 +554,22 @@ static int sk_psock_skb_ingress_enqueue(struct sk_b=
uff *skb,
>  {
>  	int num_sge, copied;
> =20
> -	/* skb_to_sgvec will fail when the total number of fragments in
> -	 * frag_list and frags exceeds MAX_MSG_FRAGS. For example, the
> -	 * caller may aggregate multiple skbs.
> +	/* skb_to_sgvec will fail with -EMSGSIZE when the total number of
> +	 * fragments in frag_list and frags exceeds MAX_MSG_FRAGS, or with
> +	 * -EFAULT when the range touches unreadable fragments.
>  	 */
>  	num_sge =3D skb_to_sgvec(skb, msg->sg.data, off, len);
>  	if (num_sge < 0) {
> +		if (num_sge !=3D -EMSGSIZE)
> +			return num_sge;
> +
> +		if (!skb_frags_readable(skb))
> +			return -EFAULT;

[Severity: Low]
Is this !skb_frags_readable(skb) check reachable?

skb_to_sgvec() calls __skb_to_sgvec() with recursion_level =3D 0, so on an
unreadable skb it either finishes in the linear head or returns -EFAULT
before the nr_frags and frag_list loops that can return -EMSGSIZE.

Because num_sge !=3D -EMSGSIZE already returns that -EFAULT, this branch is
unreachable dead code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797037761.gi=
t.tavip@google.com?part=3D6
