Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892413;
	b=5WawbPSDka8H/x0evGTraXvhARg+9VNo7MqpbPnf/Syi0sStetgNBBez6JHnkBnwbIbo
	 3Q46aBYFPTf+kXdeULox7aAaU8ENGFsUz6tGRQvJC2Wt3cj1tBYRjMdvkDlmiZBN/J9PY
	 effJ0zhLTr8aEaxewuR8KNvvPaCDNWLRqlVcn26wy8kfJoXXotvmimEH9p0XdLEtUDPRC
	 u53geUNk2zor/CFHg11RzSjpWCV8LXB30WO/gsCUDVbVQ0rqW9qyPFpQuH2omlM4Gg1AB
	 hh1l6tNrJFBE34izR5bSX4VOiG2MpNqkhRDML8DfCoqMjiyUe5lgOpobFkpOpNiqafw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892413;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l0WDcdajnlp5wXymoI9h3x1VSG3uZq3Jh11LSvGKYCg=;
	b=smy6B0vov/gAiAFyCYr1W3bDHel3126nFBf2VQPwfdUHcFGVzHAk7DFw+oiQuSQNW+Od
	 7Q7c+IPC9QYKS9d1Piz7Fb8kB/GXBCDwf0a33toPTGvCn3n951S0eKE928/+mMUd+92SR
	 rLfBry3zFnKWtj4jKEdNNHdZ8wKJVzjPs9dr9HNhaVjt+zCMQDwAWSxhlvj5oinElfNdN
	 JUd4hLMx89i7uYIVw44HaIL/PfBoRo/AeFSmlCtXqzm2t8iPle6xbWV0WR33Om538rfPd
	 k+Nn97FmGqkf9PIPYX6B2OdpgrLXxbReAjmzYyXkCzhwlh/Ei0Q7ag6RQzk2xZY1DHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=moZ32PtW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F2A7606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 08:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=moZ32PtW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0488A1F0092B;
	Thu, 10 Dec 2026 08:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892413;
	bh=l0WDcdajnlp5wXymoI9h3x1VSG3uZq3Jh11LSvGKYCg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=moZ32PtWl9nZ3vB3JA7ug8tHkEpW/X/Cc8wWlLvqsz/Eb1D/wfHTd9rS9IjRBDLZD
	 02c6pUf6R8ovine7AA3EB4l68AVL7hJDbIv19iHQ6c7l5L6o7Q2OC1o74tXxyQADjs
	 U3BSUzcjMwG/4lajmt3lcy/ocd/ohcr0VS2Oj1ZMJ3uHFe5y8fBn5W7S2oO+BK13mG
	 1pwPEiOi/GMIhTbqcSabEratY+tVdcXTruTbjMD1mnqZoOODpfo0rFmz8fNqjyVM8K
	 ELhb0HLzAA1JzWqwk+MzbxceuHbJkZHH5OJsewg9Rb89Xn4awbzqootiW+IlP8La0S
	 zu+BybiTGMvJg==
Message-ID: <sashiko-outbox-260566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] selftests/bpf: Test empty UDP datagram through
 sockmap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Feng Yang" <yangfeng59949@163.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261210080717.714793-4-yangfeng59949@163.com>
References: <20261210080717.714793-1-yangfeng59949@163.com>
 <20261210080717.714793-4-yangfeng59949@163.com>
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
Date: Thu, 10 Dec 2026 08:46:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: stale rcv buffer weakens data check after empty
  UDP datagram
--

commit 7146a0d26b4dac506807ff299a4d254527e0c3fe
Author: Feng Yang <yangfeng@kylinos.cn>

selftests/bpf: Test empty UDP datagram through sockmap

This commit adds two BPF sockmap selftests covering empty UDP datagrams on
both ingress SK_PASS and egress redirect paths.

> diff --git a/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c b/too=
ls/testing/selftests/bpf/prog_tests/sockmap_basic.c
> index 1fef6ec2ba7ae..aaddb0daad05d 100644
> --- a/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
> +++ b/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
> @@ -1325,6 +1325,133 @@ static void test_sockmap_multi_channels(int sotyp=
e)
>  	test_sockmap_pass_prog__destroy(skel);
>  }
> =20
> +static void test_sockmap_udp_empty_datagram(void)
> +{

[ ... ]

> +	recvd =3D recv_timeout(srv, rcv, sizeof(rcv), 0, IO_TIMEOUT_SEC);
> +	if (!ASSERT_EQ(recvd, sizeof(buf), "recv(baseline)") ||
> +	    !ASSERT_OK(memcmp(buf, rcv, recvd), "baseline data mismatch"))
> +		goto end;

[ ... ]

> +	sent =3D xsend(cli, buf, sizeof(buf), 0);
> +	if (!ASSERT_EQ(sent, sizeof(buf), "xsend(data)"))
> +		goto end;
> +
> +	recvd =3D recv_timeout(srv, rcv, sizeof(rcv), 0, IO_TIMEOUT_SEC);
> +	if (!ASSERT_EQ(recvd, sizeof(buf), "recv(data after empty datagram)") ||
> +	    !ASSERT_OK(memcmp(buf, rcv, recvd), "data mismatch"))
> +		goto end;

[Severity: Low]
Should rcv be cleared (or a different payload sent) before the second
recv_timeout()?  rcv still holds the bytes from the baseline read, so
memcmp(buf, rcv, recvd) would still pass if recv_timeout() returned
sizeof(buf) without copying new data into rcv.

test_sockmap_udp_empty_datagram_redir() has the same issue.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210080717.7147=
93-1-yangfeng59949@163.com?part=3D3
