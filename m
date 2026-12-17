Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517954;
	b=Xaa2tlOZSOCbXKstV91CKe0FB0iOsY8mwF9TPIehLFsMZvHjWsUKZtt+Fv4i3V3SOhYQ
	 DIQZTTrpKxA50hUjJLsz0zcV3eBYFzvPaXqKEALGDEWsXcCyRDZ7bmzRTpUF4ZafoBDlq
	 h4Bs7f0SUJ68cRN5plh/DIyG+Jx96zs3fCGIR601k9Vp6W4spOIhMkOnGGkJQ/KZtusLq
	 TP0s3jpKXWSPhF9mm9tuEon/6ia7ItRVew2DpDskIlglnHRrrMb/+6KJoPFzuUeVmOhyH
	 x5THkob+5OO1dKkhQaa8zLy2YOPuXevY8v4Vipd3NYpPUebT9bJMowxdvwi+XxVE9Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517954;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=kqreUxNyPAbZHrlD5EYdkMmsLmqhAEcQDmbqVPxfbdI=;
	b=ipvTz/r64qNs6H/G6iuR/Eynbk6PYwpLUxk6jqIJrVIRw3ca+B0lagBSHx1j96Sy1P1T
	 mKB+MJ1HKFDnEk8vHUSb7xVzO2eY5dCBg2F6G+WOXu6knFFdFqi3qx/YqseOwSDSxsc3R
	 NYCdHRN9lyR08FJzR6ws/UE+e1XdrheD6GwpfMTYSg11K00OvLM0HiXz8gpdhZpbRm74J
	 NnX8XqgvoIjsk4cXAv2o7hKlRiNQkRtcuf6uXFXAXZKM6YzhPmUZEVlQisSebOM+KszBT
	 oMK+e0RbUUs0dk5aSUjMtLxCLyyfeyumNPHomUKwRm9ucH8fboY1kBlcb+f+TZ7HB1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O54E2j6G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C878B606A31D;
	Thu, 17 Dec 2026 14:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O54E2j6G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8379E1F00936;
	Thu, 17 Dec 2026 14:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517954;
	bh=kqreUxNyPAbZHrlD5EYdkMmsLmqhAEcQDmbqVPxfbdI=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=O54E2j6G1/L4dpaQFhM4th3kyueuY8xGIRCsVO5rhwsK2Am3sDyT83oR3fPh+lGq5
	 mfrsU47vp/vUEE487JeSjVdx/0g8dLbbyF2H2q/jQln/yBJ3agEfkhSpmASV7lsLcW
	 veJ1HjkvsBROw7O6yucHpQUh9xEFUNkckucCbT5lSV7OIby+hGks2bVYZo6E5DNmdW
	 1fMU+9pjN9Df4vYcfDuC5L0wgFN5sdaCDFTWPWvhq2EXflVY7u51PIjpERlYYdGwSv
	 sr/+jDS7+xZXHOXfwz54jjhq45wwLecVAX5WKOViS/f6G5Y3zQLue4hcNtJl7Luh5A
	 SlN4ClWn8xFlA==
Content-Type: multipart/mixed; boundary="===============7354494119423710415=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <f83a7b174c541c279ce75477bdba53b964f5b1f89241d325fd391ec8cf6c3309@mail.kernel.org>
In-Reply-To: <20261217134102.1002987-12-razor@blackwall.org>
References: <20261217134102.1002987-12-razor@blackwall.org>
Subject: Re: [PATCH bpf-next v3 11/12] selftests/bpf: test XDP multi attachments
From: bot+bpf-ci@kernel.org
To: razor@blackwall.org,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,kuba@kernel.org,hawk@kernel.org,sdf@fomichev.me,memxor@gmail.com,mykolal@meta.com,willemb@google.com,pabeni@redhat.com,horms@kernel.org,netdev@vger.kernel.org,razor@blackwall.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 17 Dec 2026 14:32:32 +0000 (UTC)

--===============7354494119423710415==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: test XDP multi attachments

TL;DR: Nit only, in the xdp_multi selftest: attach() takes an ifindex
parameter that every caller sets to env->ifindex, so it could read
env->ifindex like it does env->mode.

> diff --git a/tools/testing/selftests/bpf/prog_tests/xdp_multi.c b/tools/testing/selftests/bpf/prog_tests/xdp_multi.c
> new file mode 100644
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/xdp_multi.c

[ ... ]

> +static struct bpf_link *attach(struct xdp_multi_env *env,
> +			       struct bpf_program *prog, int ifindex,
> +			       __u32 flags, int relative_fd, __u64 revision)
> +{
> +	LIBBPF_OPTS(bpf_xdp_multi_opts, opts,
> +		    .flags = flags,
> +		    .relative_fd = relative_fd,
> +		    .mode = env->mode,
> +		    .expected_revision = revision);
> +
> +	return bpf_program__attach_xdp_multi(prog, ifindex, &opts);
> +}

This isn't a bug, but every caller of attach() passes env->ifindex, both
in attach_fails() and in test_chain(), test_redirect(), test_frags() and
test_unregister().

Could attach() read env->ifindex the same way it reads env->mode, and drop
the ifindex parameter?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50071085727
--===============7354494119423710415==--
