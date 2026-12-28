Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.212.243.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453765;
	b=G8cX1YFhot+dimVAe/hwgLZ5En2LgJu/6/R9nmeI74Me7kT7t9vz6TYVQ28ZepAUUr3E
	 2uDj93FiJouou0RDOX/6NX9lEoBZ/tM8QxH9MW1zRaisOLNYJxculMRPTca8wvK2n3Dw1
	 5pBF54O9DLo2frg+NrC0rrwaeLCH67GPLAK9Yi1YzUhQLXR/UAfX97N8F0yCknYnvBcwY
	 yhcn6MR3HwKiia68hcSVI+kdGOFB2qqBjp7vWKF32MWFiNd+2GUC8h/EvpXFIbHUkcjfB
	 Ex5k46d0giqPHzggmp/gDn7qz4r1me/xwmduUH6CAhI7/Bb9KzuyYb0m0JLv1B3Fbug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453765;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=DSKAl7D/0wEh/uUoLgMnzkIkPDOU9XL9zuUWNJAMV40=;
	b=rmx/ZzqdC3tD/lZ/lGdla073OlkFa8NyCPAjdOHljn1nOXn8ZFPGMTJpgnpGfAXML/AY
	 +8PjsIaaFpJWyTVfoEe3nVoFhSiNlB/pagqkxtXHZmvIfXyS9mIPBgI6MC4cSDKKJMtFT
	 AyecMmnPjDkNlbd8AgQARE4q5XAjxxeQkUMHDgw7nbVIljtZOHs7FRJz01jLwq6tvuH7F
	 JgI2bZnars0LQPzca9a9eDZbuvI6r+vsbgAkJEKX94iK3ygfI5SPpawuClIboNvK8wCIC
	 dqYlvvZa0JrgbyHj/DQcfp02BXr8sVMnahoMvBtEuh8UKZEPmyq/gCPPESCl4k39sMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rsg.ci.i.u-tokyo.ac.jp;
	spf=pass smtp.mailfrom=rsg.ci.i.u-tokyo.ac.jp;
	dkim=pass header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=IldlJCHL;
	arc=none smtp.remote-ip=49.212.243.89
Received: from www3579.sakura.ne.jp (www3579.sakura.ne.jp [49.212.243.89])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C611606A682
	for <vhost-user@lists.linux.dev>; Mon, 28 Dec 2026 10:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C611606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rsg.ci.i.u-tokyo.ac.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsg.ci.i.u-tokyo.ac.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=IldlJCHL
Received: from [133.11.54.183] (h183.csg.ci.i.u-tokyo.ac.jp [133.11.54.183])
	(authenticated bits=0)
	by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6BSAT1fY007224
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
	Mon, 28 Dec 2026 19:29:01 +0900 (JST)
	(envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=DSKAl7D/0wEh/uUoLgMnzkIkPDOU9XL9zuUWNJAMV40=;
        c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
        h=From:Message-ID:To:Subject:Date;
        s=rs20250326; t=1798453741; v=1;
        b=IldlJCHLJLVdUXS5aX8dR0VuK2vNfO96vF8FooP4ugTNRoelf67Fg5MvB2UlBp8p
         Mi7SrTA82vhtA7CZKshkFFMh+D8cGeRQBl9E+C5ORVATE8QR5rDDQGHOwzMg9IwR
         ccYIyCct7T3N3pknyDBHf1qrcwE7JW2RbOhLkHj2NzAwqQBTHIatG73X8RPE00tK
         pKfmXqHlNwUryl1/5yPzxmZ8A1yyRP3Ez/i5MhDgWC0KYHQHUZhas4aMVsGcJu0i
         LyQ+paHl82oycMUUVXXt9SmHN/a7hrPiMZ+oXI0wFFR7ErMBIzXO+fIB65mViJDM
         tSNJ8vzgReTup6beakiqFw==
Message-ID: <c10c1f42-0202-4ede-a574-a498a4847231@rsg.ci.i.u-tokyo.ac.jp>
Date: Mon, 28 Dec 2026 19:29:01 +0900
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 11/22] docs/interop/vhost-user-gpu: document socket
 lifetime
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
        qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>,
        Stefano Garzarella <sgarzare@redhat.com>,
        Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
        vhost-user@lists.linux.dev
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
 <20261210-issue-4848-v8-11-a95201970bb0@redhat.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <20261210-issue-4848-v8-11-a95201970bb0@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 2026/12/10 21:59, Marc-André Lureau wrote:
> The protocol does not say whether VHOST_USER_GPU_SET_SOCKET may be sent
> more than once, nor what happens to outstanding replies when the device
> stops. QEMU sends a new socket on each device start, and a front-end
> may also keep the socket across a restart, so the back-end has to
> replace the socket and discard stale replies.
> 
> Document both cases.
> 
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
> ---
>   docs/interop/vhost-user-gpu.rst | 18 ++++++++++++++++++
>   1 file changed, 18 insertions(+)
> 
> diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-gpu.rst
> index 6e65a1b78741..0c9aafb1b46e 100644
> --- a/docs/interop/vhost-user-gpu.rst
> +++ b/docs/interop/vhost-user-gpu.rst
> @@ -187,6 +187,24 @@ New messages and communication changes are negotiated thanks to the
>   Communication
>   =============
>   
> +Socket lifetime
> +---------------
> +
> +The front-end may send ``VHOST_USER_GPU_SET_SOCKET`` more than once,
> +for example on each device start. The back-end must then stop using the
> +previous socket, including any reply it was waiting for.
> +
> +A new socket resets the protocol state: no protocol feature is
> +enabled, and the scanouts, DMABUFs and cursor set on the previous
> +socket are dropped. The back-end must negotiate the protocol features
> +and set the scanouts again on the new socket before updating them.

This requires dropping scanouts, DMA-BUFs and cursor state on socket 
replacement, then setting scanouts again before updating them.

Neither implementation does this:
- The frontend retains its display state across stop.
- The backend replaces the socket and negotiates features without
   replaying scanouts.

I think it is simpler to limit the scope to the pure protocol and to 
leave the frontend and backend state manipulated with the protocol intact.

Regards,
Akihiko Odaki

> +
> +When the device is stopped, the front-end may close its end of the
> +socket or keep it for the next start. If it keeps it, replies to
> +requests sent before the stop may still arrive after it. The back-end
> +must consume and discard them, so they are not taken for the replies to
> +later requests.
> +
>   Message types
>   -------------
>   
> 

